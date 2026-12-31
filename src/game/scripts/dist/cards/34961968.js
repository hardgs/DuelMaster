// GENERATED from 34961968.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(34961968, (c) => {
  c.trigger({
    range: ["grave"],
    speed: 1,
    event: "attack_declared",
    description: "When your opponent's monster declares an attack, you can remove from play this card from your Graveyard to make the Battle Damage taken by 1 \"Gazelle the King of Mythical Beasts\" or \"Phantom Beast\" monster 0.",
    condition: (g) => {
      return ((g.attack != null) && (g.attack.player !== g.player));
    },
    operation: (g) => {
    },
  });
}, { name: "Phantom Beast Thunder-Pegasus" });
