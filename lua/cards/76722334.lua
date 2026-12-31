-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(76722334, "Capshell", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "You can only use 1 of the following effects of \"Capshell\" per turn, and only once that turn.\n\u{25cf} If this card is Tributed: You can draw 1 card.\n\u{25cf} If this card is used as material for a Fusion, Synchro, or Link Summon: You can draw 1 card.\n\u{25cf} If this card is detached from an Xyz Monster to activate that",
    operation = function(g)
      kit.op(g, { op = "draw", n = 1, who = "me" })
      kit.op(g, { op = "draw", n = 1, who = "me" })
      kit.op(g, { op = "draw", n = 1, who = "me" })
    end,
  }
end)
