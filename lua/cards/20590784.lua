-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(20590784, "Stardust Re-Spark", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When an opponent's Special Summoned monster declares a direct attack, if its ATK is greater than or equal to your LP: Negate the attack, and if you do, draw 1 card, then you can Special Summon 1 \"Stardust\" monster from your Extra Deck or Graveyard.",
    operation = function(g)
      kit.op(g, { op = "negateAttack" })
      kit.op(g, { op = "draw", n = 1, who = "me" })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck", "grave" }, filter = { names = { "stardust" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
