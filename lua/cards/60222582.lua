-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(60222582, "Galaxy Expedition", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If you control a Level 5 or higher \"Photon\" or \"Galaxy\" monster: Special Summon 1 Level 5 or higher \"Photon\" or \"Galaxy\" monster from your Deck in Defense Position.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "photon", "galaxy" }, kind = "monster", levelMin = 5 }, n = { min = 1, max = 1 } }, pos = "defense" })
    end,
  }
end)
