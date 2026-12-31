-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(91438994, "Genex Ally Bellflame", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card gains 100 ATK for each Genex Counter on the field.",
    stat = { atk = function(g, t) return 100 * #kit.candidates({ t = "cards", who = "both", where = "field", filter = {} }, g) end },
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "battle_destroyed",
    mandatory = true,
    description = "If this card is destroyed by battle and sent to the Graveyard: Inflict 300 damage to your opponent for each Genex Counter that was on this card.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "damage", n = 300, who = "opponent" })
    end,
  }
end)
