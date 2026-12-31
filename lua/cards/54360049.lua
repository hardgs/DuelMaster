-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(54360049, "Catoblepas and the Witch of Fate", function(c)
  c:trigger{
    range = { "monster", "spell", "field" },
    speed = 1,
    event = "special_summoned",
    description = "When your opponent Special Summons a monster(s), you can remove from play 1 monster with ?",
    condition = function(g) return (g.event.player ~= g.player) end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:ignition{
    range = { "grave" },
    description = "ATK from your Graveyard to destroy that Special Summoned monster(s).",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
