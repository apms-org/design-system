import { Row, Stack } from "../lib/ui.jsx";

const { Drawer, Severity, Sparkline, FindingRow, FixStep, ProblemList, ProblemRow, EventRow, Toast, Button, IconButton, Badge, PasswordInput, Icon } = window.APM;
const { useState } = React;

const box = { width: "100%", maxWidth: 560, display: "flex", flexDirection: "column", border: "1px solid var(--border)", borderRadius: "var(--radius-lg)", background: "var(--surface)", overflow: "hidden" };
const line = { borderTop: "1px solid var(--border)" };

export function Severity_Levels() {
  return (
    <Row gap={6}>
      <Severity level="critical">Exposed</Severity>
      <Severity level="high">Reused</Severity>
      <Severity level="medium">Old</Severity>
      <Severity level="low">Passkey available</Severity>
    </Row>
  );
}

export function Severity_Plain() {
  return (
    <Row gap={6}>
      <Severity level="critical" />
      <Severity level="high" />
      <Severity level="medium" size="sm" />
      <Severity level="low" size="sm" />
    </Row>
  );
}

export function Severity_Column() {
  return (
    <Row gap={16}>
      <Severity level="critical" plain />
      <Severity level="high" plain />
      <Severity level="medium" plain />
      <Severity level="low" plain />
    </Row>
  );
}

export function Sparkline_Score() {
  return (
    <Row gap={12} align="center">
      <span className="display" style={{ fontVariantNumeric: "tabular-nums" }}>81</span>
      <span style={{ fontSize: 13, color: "var(--text-tertiary)" }}>of 100</span>
      <Sparkline values={[58, 61, 61, 66, 70, 74, 81]} min={0} max={100} width={72} height={24} label="Score over the last 7 days" />
      <span style={{ fontSize: 13, color: "var(--text-secondary)" }}>+23 since Sep 30</span>
    </Row>
  );
}

export function FindingRow_FixTheseFirst() {
  return (
    <div style={box}>
      <FindingRow title="GitHub" impact={12} onClick={() => {}} issues={[{ label: "Exposed", severity: "critical" }, { label: "Weak", severity: "high" }, { label: "Reused", severity: "high" }]} />
      <div style={line}><FindingRow title="staging deploy key" subtitle="work" icon="terminal" impact={4} onClick={() => {}} issues={[{ label: "SSH keys", severity: "medium" }]} /></div>
      <div style={line}><FindingRow title="Figma" dismissed onClick={() => {}} issues={[{ label: "Passkey available", severity: "low" }]} /></div>
    </div>
  );
}

export function EventRow_Activity() {
  return (
    <div style={box}>
      <EventRow severity="high" icon="lock" title="4 wrong passwords before this unlock" body="Last attempt today at 14:02 from pm." time="2h" source="pm" action={<Button size="sm">This was me</Button>} />
      <div style={line}><EventRow severity="critical" icon="shield-alert" title="Audit log changed outside APM" body="The signature on 3 entries does not match. Check who has access to this Mac." time="Mon" source="System" action={<Button size="sm">This was me</Button>} /></div>
      <div style={line}><EventRow severity="low" icon="clock" title="Unlocked at an unusual hour" body="Unlocked at 03:12. You usually unlock between 08:00 and 23:00." time="Tue" source="This app" acknowledged action={<Badge size="sm" icon="check">Acknowledged</Badge>} /></div>
    </div>
  );
}

export function Drawer_Finding() {
  const [open, setOpen] = useState(true);
  const dismiss = [{ label: "Dismiss", icon: "eye-off" }];
  return (
    <>
      <Button icon="panel-left" onClick={() => setOpen(true)}>Open details</Button>
      <Drawer open={open} onClose={() => setOpen(false)} layer="contained" autoFocus={false} width={400} name="GitHub" title="GitHub" description="Login · work · github.com"
        actions={<IconButton icon="arrow-up-right" label="Open item" />} meta="3 problems, 2 fixes" metaEnd={<>Fixing all of them: <b>+8</b></>}>
        <FixStep n={1} primary title="Change the password" impact={6} why="Attackers try guessable, leaked and reused passwords first, and a new random one is none of those."
          actions={<Button size="sm" variant="primary" icon="key-round" onClick={() => setOpen(false)}>Change password</Button>}>
          <ProblemList>
            <ProblemRow severity="high" title="Reused password" detail="Also used by Figma and Notion." menu={dismiss} />
            <ProblemRow severity="medium" title="Not changed in 14 months" detail="Last changed Aug 2, 2025." menu={dismiss} />
          </ProblemList>
        </FixStep>
        <FixStep n={2} title="Turn on two-factor" impact={2} why="With a code, someone who has the password still can't sign in."
          actions={<><Button size="sm" icon="timer">Add 2FA</Button><Button size="sm" variant="ghost">Open github.com</Button></>}>
          <ProblemList>
            <ProblemRow severity="high" title="Two-factor available" detail="github.com supports authenticator codes." menu={dismiss} />
          </ProblemList>
        </FixStep>
      </Drawer>
    </>
  );
}

export function FixStep_Steps() {
  const dismiss = [{ label: "Dismiss", icon: "eye-off" }];
  return (
    <Stack gap={20} width={420}>
      <FixStep n={1} primary title="Change the password" impact={8} why="Attackers try guessable, leaked and reused passwords first, and a new random one is none of those."
        actions={<><Button size="sm" variant="primary" icon="key-round">Change password</Button><Button size="sm" icon="external-link">Open change page</Button></>}>
        <ProblemList>
          <ProblemRow severity="critical" title="Easy to guess" detail="It uses a common word and a date or year." menu={dismiss} />
          <ProblemRow severity="critical" title="Found in a data breach" detail="This password appears 20,181 times in known breaches." menu={dismiss} />
          <ProblemRow severity="high" title="Similar password" detail={<>Almost the same as <Button variant="link">Figma</Button>.</>} menu={dismiss} />
        </ProblemList>
      </FixStep>
      <FixStep n={2} title="Add a passkey" impact={1} actions={<Button size="sm" icon="fingerprint">Add a passkey</Button>}>
        <ProblemList>
          <ProblemRow severity="medium" title="Passkey available" detail="github.com supports passkeys, which can't be phished or reused." menu={dismiss} />
        </ProblemList>
      </FixStep>
    </Stack>
  );
}

export function Toast_Warning() {
  return <Toast title="3 wrong passwords since your last unlock" description="Last: today 14:02 from pm." tone="warning" action={<Button size="sm" variant="ghost">Review activity</Button>} />;
}

export function PasswordInput_Wait() {
  return (
    <Stack gap={12} width={360}>
      <PasswordInput error="That password isn't right." disabled />
      <span style={{ display: "inline-flex", alignItems: "center", gap: 6, fontSize: 12, color: "var(--warning)", fontVariantNumeric: "tabular-nums" }}><Icon name="clock" size={13} />Try again in 0:42</span>
    </Stack>
  );
}

export const specs = {
  Severity_Levels: { caption: "The kind of problem as the label. Critical is `danger`, high is `warning`, medium is a `warning` outline, low is neutral." },
  Severity_Column: { caption: "`plain` keeps the icon and word without the pill, for the severity column in a `ProblemRow`." },
  Severity_Plain: { caption: "Without a label it names the level. `sm` inside rows." },
  Sparkline_Score: { caption: "Pinned to 0 and 100, beside the score and pm's trend." },
  FindingRow_FixTheseFirst: { caption: "One row per item, a chip per kind of problem in the filters' words, sorted by the points fixing it brings back.", stage: "subtle" },
  FixStep_Steps: { caption: "Problems grouped by the fix that clears them. Step 1 holds the view's one `primary`; Dismiss waits in each problem's menu.", stage: "subtle" },
  EventRow_Activity: { caption: "What happened, where and when, and one action. Acknowledged rows go quiet.", stage: "subtle" },
  Drawer_Finding: { caption: "Full height with a `border-strong` edge, the item's tile, one summary line and no foot. `layer=\"contained\"` keeps it inside this frame.", height: 520 },
  PasswordInput_Wait: { caption: "After the 4th wrong password the next try waits. `disabled` locks the field without a spinner while the time counts down." },
  Toast_Warning: { caption: "`warning` for something worth a look, with the action that goes there.", span: "half" }
};

export const notes = {
  Severity: {
    do: ["Name the kind in a row chip (\"Reused\") and the exact problem in the drawer.", "Keep the same level for the same problem everywhere."],
    dont: ["Use color without the icon and word.", "Invent levels between the four."]
  },
  Sparkline: {
    do: ["Show the current number in text beside it.", "Pin `min` and `max` for scores."],
    dont: ["Draw it with fewer than 2 points.", "Use it as the only way to read a value."]
  },
  FindingRow: {
    do: ["Group every problem of one item into one row.", "Use pm's category names on chips, the same as the filters."],
    dont: ["Put fix buttons on the row; they go in the drawer.", "Show dismissed rows unless asked."]
  },
  EventRow: {
    do: ["Lead with what happened and the number that matters.", "Offer \"This was me\" so a known event can be put away."],
    dont: ["Alarm with wording. Say what happened, not that it is scary.", "Remove acknowledged events; mute them."]
  },
  FixStep: {
    do: ["Group problems by the fix that clears them.", "Give step 1's first button the view's one `primary`."],
    dont: ["Repeat the same fix button on every problem.", "Write \"Why it matters\" under each problem; one sentence per step is enough."]
  },
  ProblemRow: {
    do: ["Lead with the problem's name; severity is the colored word beside it.", "Keep Dismiss and Restore in the ⋯ menu."],
    dont: ["Put the problem's name inside a colored pill.", "Show a separate fix button on each row."]
  },
  Drawer: {
    do: ["Use it for the details of one row while the list stays in view.", "Show the subject's logo with `src`, like its row."],
    dont: ["Open a dialog on top of a drawer.", "Add a foot when every action already sits with the step it fixes."]
  }
};
