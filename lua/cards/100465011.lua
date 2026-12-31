-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(100465011, "Zero Gate of the Void", function(c)
  c:activate{
    range = { "grave" },
    speed = 2,
    description = "Skip your next Draw Phase. When an opponent's monster with ATK greater than or equal to your LP declares a direct attack and you have no cards in your hand: You can banish this card from your GY; negate the attack, and if you do, Special Summon 1 \"Void Ogre Dragon\" monster from your Extra Deck (this",
    condition = function(g) return #g:hand(g.player) == 0 end,
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "negateAttack" })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck" }, filter = { names = { "void ogre dragon" }, race = "Dragon", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
