-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(2347477, "Micro Coder", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is sent from the hand or field to the GY as material for the Link Summon of a \"Code Talker\" monster: You can either add 1 \"Cynet\" Spell/Trap from your Deck to your hand, or, if this card on the field was used as material, you can add 1 Level 4 Cyberse monster instead.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "cynet" }, kind = "spelltrap" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
