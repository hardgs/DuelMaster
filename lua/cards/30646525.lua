-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(30646525, "Garlandolf, King of Destruction", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "ritual_summoned",
    mandatory = true,
    description = "When this card is Ritual Summoned, destroy all other face-up monsters on the field with DEF less than or equal to this card's ATK.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster", faceUp = true, excludeSelf = true }, n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "This card gains 100 ATK for each monster destroyed by this effect.",
    stat = { atk = function(g, t) return 100 * #kit.candidates({ t = "cards", who = "both", where = "monster", filter = { kind = "monster" } }, g) end },
  }
end)
