-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(25366484, "Elemental HERO Shining Flare Wingman", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card gains 300 ATK for each \"Elemental HERO\" card in your Graveyard.",
    stat = { atk = function(g, t) return 300 * #kit.candidates({ t = "cards", who = "me", where = "grave", filter = { names = { "elemental hero" } } }, g) end },
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "battle_destroyed",
    mandatory = true,
    description = "When this card destroys a monster by battle and sends it to the Graveyard: Inflict damage to your opponent equal to the ATK of the destroyed monster in the Graveyard.",
    condition = function(g) return kit.self_ok(g, "by") end,
    operation = function(g)
      kit.op(g, { op = "damagePer", who = "opponent", sel = { t = "event", n = { min = 1, max = 99, all = true } }, stat = "atk", mult = 1 })
    end,
  }
end)
