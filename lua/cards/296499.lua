-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(296499, "The Regulation of Tribe", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Declare 1 Type of monster. Monsters of the declared Type cannot attack. Tribute 1 monster from your side of the field during each of your Standby Phases. If you do not, this card is destroyed.",
    operation = function(g)
      kit.op(g, { op = "tribute", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
