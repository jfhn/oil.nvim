local M = {}
local cache = {
  users = {},
  groups = {},
  loaded = false,
}

local function load_passwd()
  local file = io.open("/etc/passwd", "r")
  if not file then return end
  for line in file:lines() do
    local name, uid = line:match("^([^:]+):[^:]*:(%d+):")
    if name and uid then
      cache.users[tonumber(uid)] = name
    end
  end
  file:close()
end

local function load_group()
  local file = io.open("/etc/group", "r")
  if not file then return end
  for line in file:lines() do
    local name, gid = line:match("^([^:]+):[^:]*:(%d+):")
    if name and gid then
      cache.groups[tonumber(gid)] = name
    end
  end
  file:close()
end

function M.init()
  if cache.loaded then return end
  load_passwd()
  load_group()
  cache.loaded = true
end

function M.get_username(uid)
  M.init()
  return cache.users[uid] or tostring(uid)
end

function M.get_groupname(gid)
  M.init()
  return cache.groups[gid] or tostring(gid)
end

return M
