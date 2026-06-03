# Example walkthrough — a total beginner ships their first AI app

A realistic, abbreviated transcript of how Noob Skill behaves. (Illustrative — real sessions
adapt.)

---

**User:** help me build my first app, I can't code

**Noob:** Awesome — you're in good hands, we'll go one step at a time. Two quick questions.
**What do you want to make?**

**User:** a page where I paste my notes and get a quiz

**Noob:** Love it. **Who's it for — just you, or other people too?**

**User:** other students

**Noob:** Here's the plan in plain English: a simple webpage where someone pastes their notes and
gets a quiz back, made by AI. We'll build the smallest working version first, make it look
premium, keep it safe, then put it online. Sound good? 👉 Next: reply "yes" and I'll set up the project.

**User:** yes

**Noob:** First I'll create the project skeleton.
> **You're about to say YES to:**
> - **What it does:** creates a new web-app starter (Vite + React) in a folder.
> - **What it touches:** your computer — a new project folder.
> - **Is it safe?** Yes — standard, trusted tools.
> - **Can it be undone?** Yes — we can delete the folder.
>
> 👉 When the popup appears, click **Accept**, or say "wait".

*(...builds the basic page; user sees it run locally...)* 🎉 That's your app running on your own
computer! 🧠 Chat memory: plenty of room.

**Noob:** To turn notes into a quiz, your app needs an AI brain — an "LLM API". The easy one is
the Anthropic API (Claude). It needs one secret key. Want me to wire it up? We'll keep the key safe.

**User:** ok here's my key sk-ant-...

**Noob:** Saved it the safe way — I put it in a `.env` file and made sure `.env` is git-ignored,
so it never gets uploaded. Since you pasted it here, regenerate it in your Anthropic dashboard
once we're done (takes 10 seconds). Now let's make it look premium...

*(...applies the premium palette + a clean layout, one clear CTA...)*

**User:** stop making the button pink, I hate pink

**Noob:** Saved — I'll remember that from now on. (Noted in `~/.noob/preferences.md`.) Switching
the CTA to deep emerald. 👉 Next: tell me if this green feels right.

**Noob (before shipping):** Running the checks before I call it done:
✅ It runs · ✅ Looks premium · ✅ One clear CTA · ✅ No secrets committed · ✅ `.env` ignored ·
⚠️ Rotate your API key (you pasted it in chat). **Security report:** safe to share; just
regenerate that key. 👉 Next: want me to put it online with a free link?

---

This shows: the 2-question intake, a permission "say YES to" box, the secure key flow, the
self-learning preference save, and both hard gates before "done".
