-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(53244294, "Number 57: Tri-Head Dust Dragon", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "special_summoned",
    description = "When this card is Special Summoned: You can target 1 monster your opponent controls; this card gains ATK equal to that monster's current ATK.",
    condition = function(g) return kit.self_ok(g, "card") end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { kind = "monster" } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "If your opponent controls more cards than you do: You can detach 1 Xyz Material from this card, then choose 1 unused Main Monster Zone or Spell & Trap Zone; while this card is face-up on the field, that zone cannot be used.",
    condition = function(g) return (#g:monsters(g.opponent) + #g:spellTraps(g.opponent)) > (#g:monsters(g.player) + #g:spellTraps(g.player)) end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
