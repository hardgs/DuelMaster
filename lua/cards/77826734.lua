-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(77826734, "Pendulum Reborn", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Special Summon 1 face-up Pendulum Monster from your Extra Deck, or 1 Pendulum Monster from your GY.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck" }, filter = { kind = "monster", faceUp = true }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
