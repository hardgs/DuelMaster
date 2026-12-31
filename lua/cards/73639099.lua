-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(73639099, "Traptrix Sera", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "This Link Summoned card is unaffected by Trap effects. You can only use each of the following effects of \"Traptrix Sera\" once per turn, and not during the Damage Step.\n\u{25cf} If a Normal Trap Card is activated: You can Special Summon 1 \"Traptrix\" monster from your Deck with a different name than the card",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "traptrix" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
