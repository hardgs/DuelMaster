-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(68661341, "Single Purchase", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "If you have 3 or more cards in your hand (other than this card), and none of them are monsters: Banish your entire hand face-up; add 1 monster from your Deck to your hand. If you do, you cannot Normal or Special Summon any monsters for the rest of this turn, except monsters with that name.",
    condition = function(g) return #g:hand(g.player) >= 3 end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
