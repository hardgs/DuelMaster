-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(97811903, "Clear Vice Dragon", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "You are unaffected by the effects of \"Clear World\". If this card attacks an opponent's monster, the ATK of this card becomes twice the ATK of the attack target, during damage calculation only. If this card would be destroyed by an opponent's card effect, you can discard 1 card instead.",
    operation = function(g)
      kit.op(g, { op = "discard", n = 1, filter = {} })
    end,
  }
end)
