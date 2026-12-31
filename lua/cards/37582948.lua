-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(37582948, "Live\u{2606}Twin Sunny's Snitch", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When this card is activated: You can add 1 \"Live\u{2606}Twin\" monster from your Deck to your hand. While you control an \"Evil\u{2605}Twin\" monster, each time your opponent Normal or Special Summons a monster(s), you gain 200 LP, and if you do, inflict 200 damage to your opponent.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "live\u{2606}twin" }, kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
      kit.op(g, { op = "damage", n = 200, who = "opponent" })
    end,
  }
end)
