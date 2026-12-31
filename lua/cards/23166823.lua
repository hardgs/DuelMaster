-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(23166823, "Ritual Beast Tamer Zefrawendi", function(c)
  c:ignition{
    range = { "monster" },
    description = "When this card is Normal or Pendulum Summoned: You can add 1 face-up \"Zefra\" monster from your Extra Deck to your hand, except \"Ritual Beast Tamer Zefrawendi\".",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "extra", filter = { names = { "zefra" }, kind = "monster", faceUp = true }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
