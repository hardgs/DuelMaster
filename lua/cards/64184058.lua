-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(64184058, "Destiny HERO - Decider", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "Level 6 or higher monsters your opponent controls cannot target this card for attacks. You can only use each of the following effects of \"Destiny HERO - Decider\" once per Duel.\n\u{25cf} If this card is Normal or Special Summoned: You can add 1 \"HERO\" monster from your GY to your hand during the End Phase o",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "grave", filter = { names = { "hero" }, kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
      kit.op(g, { op = "toHand", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
