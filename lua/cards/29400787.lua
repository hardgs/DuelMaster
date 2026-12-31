-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(29400787, "Ghostrick Parade", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Monsters cannot attack face-down Defense Position monsters, but can attack directly if all monsters their opponent controls are face-down Defense Position. Your opponent takes no damage. When an opponent's monster declares a direct attack: You can add 1 \"Ghostrick\" card from your Deck to your hand.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "ghostrick" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
