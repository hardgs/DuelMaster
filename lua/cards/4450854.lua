-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(4450854, "Qlimate Change", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Add up to 3 face-up \"Qli\" Pendulum Monster Cards from your Extra Deck to your hand.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "extra", filter = { names = { "qli" }, kind = "monster", faceUp = true }, n = { min = 1, max = 3 } }, reveal = true })
    end,
  }
end)
