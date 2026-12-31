-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(9024198, "D/D/D Abyss King Gilgamesh", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "special_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Special Summoned: You can activate this effect; you cannot Special Summon monsters for the rest of this turn, except \"D/D\" monsters, also place 2 \"D/D\" Pendulum Monsters with different names from your Deck in your Pendulum Zones, and if you do, take 1000 damage.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this Link Summoned card is destroyed by battle with an opponent's attacking monster, or by an opponent's card effect while in its owner's Monster Zone: You can Special Summon 1 \"D/D\" monster from your Extra Deck or GY in Defense Position.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck", "grave" }, filter = { names = { "d/d" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "defense" })
    end,
  }
end)
