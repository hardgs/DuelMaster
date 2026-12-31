-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(6622715, "Encode Talker", function(c)
  c:continuous{
    range = { "monster" },
    description = "Once per turn, before damage calculation, if your monster this card points to battles an opponent's monster with higher ATK than it: You can make that monster unable to be destroyed by that battle, also you take no battle damage from that battle. After that damage calculation, have this card or 1 mo",
  }
end)
