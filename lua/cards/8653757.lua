-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(8653757, "Photon Timestop", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Take 1 \"Photon\" or \"Galaxy\" Continuous Spell/Trap from your Deck and either add it to your hand or place it face-up on your field.",
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:activate{
    range = { "set" },
    speed = 2,
    description = "If this Set card in its owner's control is destroyed by your opponent's card effect during your opponent's turn and you control \"Galaxy-Eyes Photon Dragon\" or an Xyz Monster that has it as material: You can activate this effect; it becomes the End Phase of this turn.",
    condition = function(g) return (not g.isMyTurn) end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
