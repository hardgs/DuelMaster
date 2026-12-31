-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(23639291, "Raging Cloudian", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Activate only when a \"Cloudian\" monster(s) you control is destroyed by its own effect and sent to the Graveyard. Special Summon 1 of those monsters from your Graveyard in Attack Position and place 1 Fog Counter on it. It cannot be changed to Defense Position by a card effect.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
      kit.op(g, { op = "counter", mode = "add", kind = "Fog", n = 1, sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
