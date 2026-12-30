// Floating chat: World, Duel, and "invite to my room"
class Chat {
  constructor(app) {
    this.app = app;
    this.channel = 'world';
    this.log = { world: [], duel: [] };
    this.friends = [];
    this.requests = [];
    document.body.insertAdjacentHTML('beforeend', `
      <button id="chat-fab" type="button" aria-label="Chat"><i class="fa-solid fa-comments" aria-hidden="true"></i><b hidden></b></button>
      <section id="chat-box" hidden aria-label="Chat">
        <header><button type="button" data-ch="world" class="on">World</button><button type="button" data-ch="duel">Duel</button><button type="button" data-ch="friends">Friends</button><button type="button" data-close aria-label="Close"><i class="fa-solid fa-xmark" aria-hidden="true"></i></button></header>
        <ul aria-live="polite"></ul>
        <form><button type="button" data-invite title="Invite to my room" aria-label="Invite to my room"><i class="fa-solid fa-gamepad" aria-hidden="true"></i></button><input maxlength="200" placeholder="Message" aria-label="Message"><button type="submit">Send</button></form>
      </section>`);
    this.fab = document.getElementById('chat-fab');
    this.box = document.getElementById('chat-box');
    this.input = this.box.querySelector('input');
    this.unread = 0;
    this.fab.addEventListener('click', () => this.toggle(this.box.hidden));
    this.box.addEventListener('click', (e) => this.click(e.target.closest('button')));
    this.box.querySelector('form').addEventListener('submit', (e) => {
      e.preventDefault();
      const text = this.input.value.trim();
      const body = this.channel === 'friends' ? { type: 'friend-add', id: Number(text.replace('#', '')) } : { channel: this.channel, to: this.peer, text };
      if (text && this.send(body)) this.input.value = '';
    });
    this.input.addEventListener('keydown', (e) => e.stopPropagation()); // typing must not trigger game keys
    window.addEventListener('dm-chat', (e) => this.receive(e.detail));
  }

  async click(b) {
    if (!b) return;
    const { act } = b.dataset, id = Number(b.dataset.id);
    if (b.dataset.ch) {
      this.channel = b.dataset.ch;
      if (this.channel === 'friends') this.send({ type: 'friends' });
      this.render();
    } else if (act === 'dm') {
      this.channel = 'dm';
      this.peer = id;
      this.send({ type: 'history', with: id });
      this.render();
    } else if (act === 'invite') {
      if (!this.app.lobby?.currentRoomId) this.app.ui.showToast('info', 'Create or join a room first');
      else this.send({ invite: true, channel: 'dm', to: id });
    } else if (act) this.send({ type: act, id });
    else if ('close' in b.dataset) this.toggle(false);
    else if ('invite' in b.dataset) {
      if (!this.app.lobby?.currentRoomId) this.app.ui.showToast('info', 'Create or join a room first');
      else this.send({ invite: true });
    } else if (b.dataset.join) {
      const password = b.dataset.locked ? await this.app.ui.prompt(this.app.i18n.t('auth.password'), '') : undefined;
      if (password === null) return;
      this.toggle(false);
      location.hash = '#lobby';
      this.app.ws.sendJoinRoom(b.dataset.join, password);
    }
  }

  send(body) {
    const socket = this.app.ws?.ws;
    if (socket?.readyState !== 1) { this.app.ui.showToast('info', 'Sign in to chat'); return false; }
    socket.send(JSON.stringify(body));
    return true;
  }

  toggle(open) {
    this.box.hidden = !open;
    if (!open) return;
    this.unread = 0;
    this.fab.querySelector('b').hidden = true;
    if (!this.log.world.length && this.app.ws?.ws?.readyState === 1) this.send({ type: 'history' });
    this.render();
    if (matchMedia('(pointer: fine)').matches) this.input.focus();
  }

  receive(m) {
    let fresh = false;
    if (m.type === 'notice') this.app.ui.showToast('info', m.text);
    else if (m.type === 'friends') {
      fresh = m.requests.length > this.requests.length;
      this.friends = m.friends;
      this.requests = m.requests;
    } else if (m.type === 'history') this.log[m.with ? `dm:${m.with}` : 'world'] = m.messages;
    else {
      const mine = m.fromId === this.app.state.user?.id;
      const key = m.channel === 'dm' ? `dm:${mine ? m.to : m.fromId}` : m.channel;
      const log = (this.log[key] ||= []);
      log.push(m);
      if (log.length > 100) log.shift();
      fresh = !mine;
    }
    if (!this.box.hidden) this.render();
    else if (fresh) {
      const badge = this.fab.querySelector('b');
      badge.textContent = ++this.unread;
      badge.hidden = false;
    }
  }

  row(text, actions, icon) {
    const li = document.createElement('li');
    li.className = 'row';
    if (icon) {
      const dot = document.createElement('i');
      dot.className = icon;
      dot.setAttribute('aria-hidden', 'true');
      li.append(dot, ' ');
    }
    li.append(`${text} `);
    for (const [label, act, id] of actions) {
      const b = document.createElement('button');
      b.type = 'button';
      b.textContent = label;
      b.dataset.act = act;
      b.dataset.id = id;
      li.append(b, ' ');
    }
    return li;
  }

  render() {
    this.box.querySelectorAll('[data-ch]').forEach((b) => b.classList.toggle('on', b.dataset.ch === (this.channel === 'dm' ? 'friends' : this.channel)));
    const list = this.box.querySelector('ul');
    this.input.placeholder = this.channel === 'friends' ? 'Add friend: player ID' : 'Message';
    if (this.channel === 'friends') {
      list.replaceChildren(
        ...this.requests.map((r) => this.row(`${r.username} #${r.id} wants to be friends`, [['Accept', 'friend-add', r.id], ['Decline', 'friend-remove', r.id]])),
        ...this.friends.map((f) => this.row(`${f.username} #${f.id}`, [['Chat', 'dm', f.id], ['Invite', 'invite', f.id], ['Remove', 'friend-remove', f.id]], f.online ? 'fa-solid fa-circle chat-online' : 'fa-regular fa-circle chat-offline')),
      );
      return;
    }
    const key = this.channel === 'dm' ? `dm:${this.peer}` : this.channel;
    list.replaceChildren(...(this.log[key] || []).map((m) => {
      const li = document.createElement('li');
      const who = document.createElement('b');
      who.textContent = m.from;
      li.append(who, ` ${m.text} `); // text only: players cannot inject HTML
      if (m.invite) {
        const join = document.createElement('button');
        join.type = 'button';
        join.dataset.join = m.invite;
        if (m.locked) join.dataset.locked = '1';
        join.innerHTML = m.locked ? '<i class="fa-solid fa-lock" aria-hidden="true"></i> Join' : 'Join';
        li.append(join);
      }
      return li;
    }));
    list.scrollTop = list.scrollHeight;
  }
}
window.Chat = Chat;
