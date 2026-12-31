-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(95493471, "Neo Super Quantal Mech King Blaster Magna", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Each time a \"Super Quant\" Xyz Monster(s) with a different name from the cards you control is Special Summoned from the Extra Deck to a zone(s) this card points to: Draw 1 card.",
    operation = function(g)
      kit.op(g, { op = "draw", n = 1, who = "me" })
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If a face-up Xyz Monster(s) this card points to is destroyed by battle or an opponent's card effect: You can Special Summon 1 \"Super Quant\" monster from your Deck with the same original Attribute as 1 of those destroyed Xyz Monsters.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "super quant" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
