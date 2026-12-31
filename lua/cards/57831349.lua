-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(57831349, "Nine Pillars of Yang Zing", function(c)
  c:activate{
    range = { "set" },
    speed = 3,
    description = "When a Spell/Trap Card, or monster effect, is activated, and you control a \"Yang Zing\" card: Negate the activation, and if you do, shuffle that card into the Deck, then destroy 1 other \"Yang Zing\" card you control.",
    operation = function(g)
      kit.op(g, { op = "negate" })
      kit.op(g, { op = "toDeck", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "shuffle" })
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "me", where = "monster", filter = { names = { "yang zing" }, excludeSelf = true }, n = { min = 1, max = 1 } } })
    end,
  }
end)
