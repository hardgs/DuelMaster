-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(23051413, "Naturia Stag Beetle", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "Once per turn, during the Battle Step or Damage Step of this card's attack, when your opponent activates a card or effect, you can select 1 \"Naturia\" monster in your Graveyard. Special Summon that monster from the Graveyard.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "event", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
