Name        = "gopass"
NamePretty  = "Gopass"
Icon        = "dialog-password"
Description = "Search gopass entries"
SearchName  = true
Cache       = false

-- Lists entry paths only, never a secret. Entries look like
-- `category/domain/username`, and only the domain is shown and searched.
-- Selecting one types the username, then the Hyprland shortcut types the
-- password and OTP code.

local script = os.getenv("HOME") .. "/.local/bin/lumen-gopass-type"

-- Wrap a value in single quotes for use in a shell command.
local function quote(value)
  return "'" .. value:gsub("'", "'\\''") .. "'"
end

-- Best-effort restore of the username from the sanitized path segment: the
-- last dash was an `@`, and any other dash was likely a `+`.
local function username(segment)
  local at = segment:match("^.*()-")

  if not at then
    return segment
  end

  local name = segment:sub(1, at - 1):gsub("-", "+")

  return name .. "@" .. segment:sub(at + 1)
end

function GetEntries()
  local entries = {}
  local handle  = io.popen("gopass ls -f 2>/dev/null")

  if not handle then
    return entries
  end

  for line in handle:lines() do
    if line ~= "" then
      table.insert(entries, {
        Text    = line:match("^[^/]+/([^/]+)") or line,
        Subtext = username(line:match("([^/]+)$")),
        Value   = line,
        Actions = {
          select = quote(script) .. " select " .. quote(line)
        }
      })
    end
  end

  handle:close()

  return entries
end
