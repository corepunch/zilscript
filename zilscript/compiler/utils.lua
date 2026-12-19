-- Utility functions for the ZIL compiler

local Utils = {}

local operators = {
	["+"] = "ADD", ["-"] = "SUB", ["/"] = "DIV", ["*"] = "MULL",
	["=?"] = "EQUALQ", ["==?"] = "EQUALQ", ["N=?"] = "NEQUALQ",
	["N==?"] = "NEQUALQ", ["0?"] = "ZEROQ", ["1?"] = "ONEQ",
	["G=?"] = "GEQ", ["L=?"] = "LEQ",
}
local noReturn = {COND=true, PROG=true, REPEAT=true, AGAIN=true, RETURN=true,
	RTRUE=true, RFALSE=true, GLOBAL=true, LET=true}
local replacements = { ["-"] = "_", ["&"] = "_", ["?"] = "Q", ["$"] = "_DOLLAR_",
	["!"] = "_BANG_", ["/"] = "_", ["\\"] = "_" }
local function replaceNameCharacter(char)
	return replacements[char] or string.format("_%02X", string.byte(char))
end

-- Safe node attribute getter
function Utils.safeget(node, attr)
  return node and node[attr] or nil
end

-- Convert leading digits to letters (0-9 -> a-j)
function Utils.digitsToLetters(str)
  return str:gsub("^(%d+)", function(digits)
    return digits:gsub("%d", function(d)
      return string.char(string.byte('a') + tonumber(d))
    end)
  end)
end

-- Lua names are ASCII: each byte of a UTF-8 character (a non-ASCII atom such
-- as W?HÄNDE) becomes _XX. The runtime names dictionary globals the same way.
function Utils.asciiName(str)
  return (str:gsub("[\128-\255]", function(c) return string.format("_%02X", c:byte()) end))
end

-- Normalize identifier to Lua-safe name
function Utils.normalizeIdentifier(str)
	local name = str:gsub(":.*$", ""):gsub("[,.]", "")
	local _, backslashes = name:gsub("\\", "")
	return (name:gsub("[%-%&%?%$!/\\\128-\255]", replaceNameCharacter)), backslashes
end

-- Convert ZIL function name to Lua function name
function Utils.normalizeFunctionName(name)
	return operators[name] or (name:gsub(":.*$", ""):gsub("[%-%&%?%$!/\\\128-\255]", replaceNameCharacter))
end

-- Check if node is a COND expression
function Utils.isCond(n)
  return n.type == "expr" and n.name == "COND"
end

-- Check if node needs a return wrapper
function Utils.needReturn(node)
	return node.value ~= "" and (node.type ~= "expr" or not noReturn[node.name])
end

-- Get source line number from AST node
function Utils.getSourceLine(node_or_ast)
  local meta = getmetatable(node_or_ast)
  return meta and meta.source and meta.source.line or 0
end

return Utils
