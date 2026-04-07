<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List, com.knapsack.Item, com.knapsack.KnapsackResult, com.knapsack.KnapsackResultItem" %>
<%
    List<Item> items = (List<Item>) session.getAttribute("items");
    KnapsackResult knapsackResult = (KnapsackResult) session.getAttribute("result");
    Double capacityAttr = (Double) session.getAttribute("capacity");
    String errorMsg = (String) session.getAttribute("errorMsg");
%>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>KnapsackAlgo — Fractional Knapsack Visualizer</title>
    <link
        href="https://fonts.googleapis.com/css2?family=DM+Mono:wght@400;500&family=Clash+Display:wght@400;500;600;700&family=Cabinet+Grotesk:wght@400;500;700;800&display=swap"
        rel="stylesheet" />
    <link
        href="https://fonts.googleapis.com/css2?family=Bebas+Neue&family=DM+Mono:ital,wght@0,400;0,500;1,400&family=Nunito:wght@400;600;700;800&display=swap"
        rel="stylesheet" />
    <style>
        :root {
            --bg: #050A0E;
            --bg2: #0A1520;
            --bg3: #0F1E30;
            --teal: #00C9A7;
            --teal2: #00E8C2;
            --blue: #0A84FF;
            --amber: #FFB020;
            --rose: #FF4F6B;
            --white: #EEF4FF;
            --muted: #6B85A0;
            --border: rgba(0, 201, 167, 0.12);
            --card: rgba(10, 21, 32, 0.9);
            --mono: 'DM Mono', monospace;
            --head: 'Bebas Neue', sans-serif;
            --body: 'Nunito', sans-serif;
        }

        *,
        *::before,
        *::after {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
        }

        html {
            scroll-behavior: smooth;
        }

        body {
            font-family: var(--body);
            background: var(--bg);
            color: var(--white);
            min-height: 100vh;
            overflow-x: hidden;
        }

        /* ── GRID TEXTURE ── */
        body::before {
            content: '';
            position: fixed;
            inset: 0;
            background-image:
                linear-gradient(rgba(0, 201, 167, 0.03) 1px, transparent 1px),
                linear-gradient(90deg, rgba(0, 201, 167, 0.03) 1px, transparent 1px);
            background-size: 40px 40px;
            pointer-events: none;
            z-index: 0;
        }

        /* ── RADIAL GLOW ── */
        .glow-orb {
            position: fixed;
            width: 700px;
            height: 700px;
            border-radius: 50%;
            background: radial-gradient(circle, rgba(0, 201, 167, 0.07) 0%, transparent 65%);
            top: -200px;
            left: 50%;
            transform: translateX(-50%);
            pointer-events: none;
            z-index: 0;
        }

        /* ── NAV ── */
        nav {
            position: sticky;
            top: 0;
            z-index: 100;
            background: rgba(5, 10, 14, 0.88);
            backdrop-filter: blur(18px);
            border-bottom: 1px solid var(--border);
            padding: 0 48px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            height: 62px;
        }

        .nav-logo {
            font-family: var(--head);
            font-size: 22px;
            letter-spacing: 2px;
            color: var(--white);
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .nav-logo .dot {
            width: 8px;
            height: 8px;
            border-radius: 50%;
            background: var(--teal);
            animation: blink 2.4s ease-in-out infinite;
        }

        @keyframes blink {

            0%,
            100% {
                opacity: 1
            }

            50% {
                opacity: 0.3
            }
        }

        .nav-links {
            display: flex;
            gap: 36px;
        }

        .nav-links a {
            font-family: var(--mono);
            font-size: 11px;
            color: var(--muted);
            text-decoration: none;
            letter-spacing: 1px;
            transition: color 0.2s;
            cursor: pointer;
            text-transform: uppercase;
        }

        .nav-links a:hover {
            color: var(--teal);
        }

        .nav-pill {
            font-family: var(--mono);
            font-size: 11px;
            background: rgba(0, 201, 167, 0.1);
            border: 1px solid rgba(0, 201, 167, 0.25);
            color: var(--teal);
            padding: 6px 16px;
            border-radius: 100px;
            letter-spacing: 1px;
        }

        /* ── HERO ── */
        .hero {
            position: relative;
            z-index: 1;
            padding: 90px 48px 80px;
            max-width: 1100px;
            margin: 0 auto;
        }

        .hero-eyebrow {
            display: inline-flex;
            align-items: center;
            gap: 10px;
            font-family: var(--mono);
            font-size: 11px;
            color: var(--teal);
            letter-spacing: 2px;
            margin-bottom: 28px;
            text-transform: uppercase;
        }

        .hero-eyebrow::before {
            content: '';
            display: inline-block;
            width: 24px;
            height: 1px;
            background: var(--teal);
            flex-shrink: 0;
        }

        h1 {
            font-family: var(--head);
            font-size: clamp(64px, 9vw, 110px);
            line-height: 0.92;
            letter-spacing: 3px;
            margin-bottom: 28px;
        }

        h1 .t1 {
            color: var(--white);
            display: block;
        }

        h1 .t2 {
            display: block;
            -webkit-text-stroke: 1.5px var(--teal);
            color: transparent;
        }

        .hero-desc {
            font-size: 16px;
            color: var(--muted);
            max-width: 520px;
            line-height: 1.75;
            margin-bottom: 44px;
            font-weight: 600;
        }

        .hero-ctas {
            display: flex;
            gap: 14px;
            flex-wrap: wrap;
        }

        .cta-primary {
            background: var(--teal);
            color: var(--bg);
            border: none;
            border-radius: 8px;
            padding: 14px 32px;
            font-family: var(--mono);
            font-size: 13px;
            font-weight: 500;
            cursor: pointer;
            transition: all 0.2s;
            letter-spacing: 0.5px;
        }

        .cta-primary:hover {
            background: var(--teal2);
            transform: translateY(-2px);
            box-shadow: 0 8px 30px rgba(0, 201, 167, 0.3);
        }

        .cta-secondary {
            background: transparent;
            color: var(--white);
            border: 1px solid rgba(255, 255, 255, 0.15);
            border-radius: 8px;
            padding: 14px 32px;
            font-family: var(--mono);
            font-size: 13px;
            cursor: pointer;
            transition: all 0.2s;
            letter-spacing: 0.5px;
        }

        .cta-secondary:hover {
            border-color: var(--teal);
            color: var(--teal);
        }

        /* ── STATS ROW ── */
        .hero-stats {
            display: flex;
            gap: 0;
            margin-top: 60px;
            border-top: 1px solid var(--border);
            padding-top: 40px;
        }

        .hero-stat {
            flex: 1;
            padding-right: 32px;
        }

        .hero-stat+.hero-stat {
            border-left: 1px solid var(--border);
            padding-left: 32px;
            padding-right: 32px;
        }

        .hero-stat-val {
            font-family: var(--head);
            font-size: 42px;
            letter-spacing: 2px;
            color: var(--teal);
            line-height: 1;
            margin-bottom: 6px;
        }

        .hero-stat-lbl {
            font-size: 12px;
            color: var(--muted);
            font-family: var(--mono);
            letter-spacing: 1px;
        }

        /* ── SECTION ── */
        .section {
            position: relative;
            z-index: 1;
            padding: 72px 48px;
            max-width: 1100px;
            margin: 0 auto;
        }

        .sec-label {
            font-family: var(--mono);
            font-size: 11px;
            color: var(--teal);
            letter-spacing: 2.5px;
            text-transform: uppercase;
            margin-bottom: 10px;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .sec-label::before {
            content: '';
            width: 20px;
            height: 1px;
            background: var(--teal);
        }

        .sec-title {
            font-family: var(--head);
            font-size: 44px;
            letter-spacing: 2px;
            color: var(--white);
            margin-bottom: 8px;
            line-height: 1;
        }

        .sec-desc {
            font-size: 14px;
            color: var(--muted);
            max-width: 520px;
            line-height: 1.75;
        }

        .divider {
            border: none;
            border-top: 1px solid var(--border);
            margin: 0 48px;
        }

        /* ── VISUALIZER PANEL ── */
        .vis-panel {
            background: var(--card);
            border: 1px solid var(--border);
            border-radius: 20px;
            padding: 32px;
            margin-bottom: 24px;
            position: relative;
            overflow: hidden;
        }

        .vis-panel::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 2px;
            background: linear-gradient(90deg, var(--teal), transparent);
        }

        .input-row {
            display: grid;
            grid-template-columns: 1.5fr 1fr 1fr auto;
            gap: 16px;
            align-items: end;
            margin-bottom: 24px;
        }

        .field {
            display: flex;
            flex-direction: column;
            gap: 8px;
        }

        .field label {
            font-family: var(--mono);
            font-size: 10px;
            color: var(--muted);
            letter-spacing: 1.5px;
            text-transform: uppercase;
        }

        .field input {
            background: rgba(255, 255, 255, 0.04);
            border: 1px solid rgba(255, 255, 255, 0.08);
            border-radius: 10px;
            padding: 11px 16px;
            color: var(--white);
            font-family: var(--mono);
            font-size: 14px;
            outline: none;
            transition: border-color 0.2s;
        }

        .field input:focus {
            border-color: var(--teal);
            background: rgba(0, 201, 167, 0.04);
        }

        .field input::placeholder {
            color: rgba(107, 133, 160, 0.5);
        }

        .btn-add {
            background: var(--teal);
            color: var(--bg);
            border: none;
            border-radius: 10px;
            padding: 11px 24px;
            height: 44px;
            font-family: var(--mono);
            font-size: 13px;
            font-weight: 500;
            cursor: pointer;
            transition: all 0.2s;
            white-space: nowrap;
        }

        .btn-add:hover {
            background: var(--teal2);
        }

        .cap-row {
            display: flex;
            align-items: center;
            gap: 16px;
            padding-top: 20px;
            border-top: 1px solid var(--border);
        }

        .cap-row label {
            font-family: var(--mono);
            font-size: 11px;
            color: var(--muted);
            white-space: nowrap;
            letter-spacing: 1px;
        }

        .cap-row input {
            background: rgba(255, 255, 255, 0.04);
            border: 1px solid rgba(255, 255, 255, 0.08);
            border-radius: 10px;
            padding: 10px 16px;
            color: var(--white);
            font-family: var(--mono);
            font-size: 14px;
            outline: none;
            width: 130px;
            transition: border-color 0.2s;
        }

        .cap-row input:focus {
            border-color: var(--teal);
        }

        .spacer {
            flex: 1;
        }

        .btn-clear {
            background: transparent;
            color: var(--muted);
            border: 1px solid rgba(255, 255, 255, 0.1);
            border-radius: 10px;
            padding: 10px 20px;
            font-family: var(--mono);
            font-size: 12px;
            cursor: pointer;
            transition: all 0.2s;
        }

        .btn-clear:hover {
            color: var(--rose);
            border-color: var(--rose);
        }

        .btn-solve {
            background: var(--amber);
            color: #1A0A00;
            border: none;
            border-radius: 10px;
            padding: 10px 32px;
            font-family: var(--mono);
            font-size: 13px;
            font-weight: 500;
            cursor: pointer;
            transition: all 0.2s;
        }

        .btn-solve:hover {
            background: #FFC540;
            transform: translateY(-1px);
            box-shadow: 0 6px 20px rgba(255, 176, 32, 0.3);
        }

        /* ── TABLE ── */
        .tbl-wrap {
            background: var(--card);
            border: 1px solid var(--border);
            border-radius: 20px;
            overflow: hidden;
            margin-bottom: 24px;
        }

        table {
            width: 100%;
            border-collapse: collapse;
        }

        thead th {
            background: rgba(0, 201, 167, 0.06);
            font-family: var(--mono);
            font-size: 10px;
            color: var(--muted);
            letter-spacing: 2px;
            padding: 14px 20px;
            text-align: left;
            border-bottom: 1px solid var(--border);
            text-transform: uppercase;
        }

        tbody tr {
            border-bottom: 1px solid rgba(0, 201, 167, 0.06);
            transition: background 0.15s;
        }

        tbody tr:last-child {
            border-bottom: none;
        }

        tbody tr:hover {
            background: rgba(0, 201, 167, 0.03);
        }

        tbody td {
            padding: 13px 20px;
            font-size: 14px;
        }

        .td-m {
            font-family: var(--mono);
            font-size: 13px;
        }

        .td-ratio {
            color: var(--teal);
            font-family: var(--mono);
            font-size: 13px;
            font-weight: 500;
        }

        .del-btn {
            background: rgba(255, 79, 107, 0.1);
            border: 1px solid rgba(255, 79, 107, 0.2);
            color: var(--rose);
            border-radius: 6px;
            padding: 4px 14px;
            font-family: var(--mono);
            font-size: 11px;
            cursor: pointer;
            transition: all 0.2s;
        }

        .del-btn:hover {
            background: rgba(255, 79, 107, 0.22);
        }

        .empty-msg {
            padding: 48px;
            text-align: center;
            font-family: var(--mono);
            font-size: 13px;
            color: var(--muted);
        }

        /* ── RESULTS ── */
        .results-section {
            display: none;
        }

        .results-section.visible {
            display: block;
        }

        .stat-grid {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 14px;
            margin-bottom: 24px;
        }

        .stat-card {
            background: var(--card);
            border: 1px solid var(--border);
            border-radius: 16px;
            padding: 22px 20px;
            text-align: center;
            position: relative;
            overflow: hidden;
        }

        .stat-card::after {
            content: '';
            position: absolute;
            bottom: 0;
            left: 0;
            right: 0;
            height: 2px;
            background: linear-gradient(90deg, transparent, var(--teal), transparent);
            opacity: 0.5;
        }

        .stat-val {
            font-family: var(--head);
            font-size: 36px;
            letter-spacing: 2px;
            color: var(--teal);
            margin-bottom: 6px;
            line-height: 1;
        }

        .stat-val.amber {
            color: var(--amber);
        }

        .stat-val.green {
            color: #00E87A;
        }

        .stat-lbl {
            font-family: var(--mono);
            font-size: 10px;
            color: var(--muted);
            letter-spacing: 1.5px;
            text-transform: uppercase;
        }

        .cap-bar-wrap {
            background: var(--card);
            border: 1px solid var(--border);
            border-radius: 16px;
            padding: 22px 28px;
            margin-bottom: 24px;
        }

        .cap-bar-head {
            display: flex;
            justify-content: space-between;
            margin-bottom: 14px;
        }

        .cap-bar-head span {
            font-family: var(--mono);
            font-size: 12px;
            color: var(--muted);
            letter-spacing: 1px;
        }

        .cap-bar-head strong {
            font-family: var(--mono);
            font-size: 12px;
            color: var(--white);
        }

        .cap-track {
            height: 8px;
            background: rgba(255, 255, 255, 0.05);
            border-radius: 4px;
            overflow: hidden;
        }

        .cap-fill {
            height: 100%;
            border-radius: 4px;
            background: linear-gradient(90deg, var(--teal), var(--teal2));
            transition: width 0.9s cubic-bezier(0.4, 0, 0.2, 1);
            width: 0;
        }

        .r-items-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(175px, 1fr));
            gap: 14px;
            margin-bottom: 24px;
        }

        .r-item {
            background: var(--card);
            border: 1px solid var(--border);
            border-radius: 16px;
            padding: 20px 18px;
            position: relative;
            transition: all 0.35s;
            transform: translateY(24px);
            opacity: 0;
        }

        .r-item.animate {
            transform: translateY(0);
            opacity: 1;
        }

        .r-item.full {
            border-color: rgba(0, 232, 122, 0.3);
        }

        .r-item.partial {
            border-color: rgba(255, 176, 32, 0.3);
        }

        .r-item.skipped {
            opacity: 0.28;
        }

        .r-item.skipped.animate {
            opacity: 0.28;
        }

        .r-badge {
            position: absolute;
            top: -9px;
            right: 14px;
            font-family: var(--mono);
            font-size: 10px;
            font-weight: 500;
            padding: 3px 10px;
            border-radius: 10px;
        }

        .badge-full {
            background: rgba(0, 232, 122, 0.15);
            color: #00E87A;
            border: 1px solid rgba(0, 232, 122, 0.3);
        }

        .badge-partial {
            background: rgba(255, 176, 32, 0.15);
            color: var(--amber);
            border: 1px solid rgba(255, 176, 32, 0.3);
        }

        .badge-skip {
            background: rgba(255, 79, 107, 0.1);
            color: var(--rose);
            border: 1px solid rgba(255, 79, 107, 0.2);
        }

        .r-name {
            font-size: 15px;
            font-weight: 700;
            color: var(--white);
            margin-bottom: 10px;
        }

        .r-stat {
            font-family: var(--mono);
            font-size: 11px;
            color: var(--muted);
            margin-bottom: 3px;
        }

        .r-stat span {
            color: var(--teal);
        }

        .r-bar {
            height: 3px;
            background: rgba(255, 255, 255, 0.06);
            border-radius: 2px;
            margin-top: 12px;
            overflow: hidden;
        }

        .r-bar-fill {
            height: 100%;
            border-radius: 2px;
            transition: width 1s cubic-bezier(0.4, 0, 0.2, 1);
            width: 0;
        }

        .fill-full {
            background: #00E87A;
        }

        .fill-partial {
            background: var(--amber);
        }

        .alloc-wrap {
            background: var(--card);
            border: 1px solid var(--border);
            border-radius: 20px;
            overflow: hidden;
        }

        /* ── HOW IT WORKS ── */
        .steps-wrap {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 20px;
        }

        .step-card {
            background: var(--card);
            border: 1px solid var(--border);
            border-radius: 18px;
            padding: 30px 26px;
            position: relative;
            overflow: hidden;
            transition: transform 0.2s, border-color 0.2s;
        }

        .step-card:hover {
            transform: translateY(-4px);
            border-color: rgba(0, 201, 167, 0.3);
        }

        .step-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 2px;
            background: linear-gradient(90deg, var(--teal), transparent);
        }

        .step-num {
            font-family: var(--head);
            font-size: 56px;
            color: rgba(0, 201, 167, 0.1);
            line-height: 1;
            margin-bottom: 16px;
            letter-spacing: 2px;
        }

        .step-name {
            font-size: 16px;
            font-weight: 700;
            color: var(--white);
            margin-bottom: 10px;
        }

        .step-text {
            font-size: 13px;
            color: var(--muted);
            line-height: 1.75;
        }

        .step-formula {
            margin-top: 16px;
            background: rgba(0, 201, 167, 0.07);
            border: 1px solid rgba(0, 201, 167, 0.15);
            border-radius: 8px;
            padding: 10px 14px;
            font-family: var(--mono);
            font-size: 12px;
            color: var(--teal);
        }

        /* ── COMPLEXITY ── */
        .cplx-grid {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 16px;
        }

        .cplx-card {
            background: var(--card);
            border: 1px solid var(--border);
            border-radius: 16px;
            padding: 28px 20px;
            text-align: center;
            position: relative;
            overflow: hidden;
        }

        .cplx-card::before {
            content: '';
            position: absolute;
            inset: 0;
            background: radial-gradient(circle at 50% 0%, rgba(0, 201, 167, 0.07) 0%, transparent 60%);
        }

        .cplx-val {
            font-family: var(--head);
            font-size: 32px;
            color: var(--amber);
            margin-bottom: 8px;
            letter-spacing: 2px;
            line-height: 1;
        }

        .cplx-lbl {
            font-family: var(--mono);
            font-size: 11px;
            color: var(--muted);
            letter-spacing: 1px;
        }

        /* ── FOOTER ── */
        footer {
            position: relative;
            z-index: 1;
            background: var(--bg2);
            border-top: 1px solid var(--border);
            padding: 32px 48px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            margin-top: 40px;
        }

        .foot-left {
            font-family: var(--mono);
            font-size: 13px;
            color: var(--muted);
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .foot-left .teal {
            color: var(--teal);
        }

        .foot-right {
            font-family: var(--mono);
            font-size: 11px;
            color: rgba(107, 133, 160, 0.5);
            letter-spacing: 1px;
        }

        /* ── TOAST ── */
        .toast {
            position: fixed;
            bottom: 32px;
            right: 32px;
            z-index: 999;
            background: var(--bg3);
            border: 1px solid var(--border);
            border-radius: 12px;
            padding: 14px 22px;
            font-family: var(--mono);
            font-size: 13px;
            color: var(--white);
            transform: translateY(80px);
            opacity: 0;
            transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
            pointer-events: none;
        }

        .toast.show {
            transform: translateY(0);
            opacity: 1;
        }

        .toast.error {
            border-color: rgba(255, 79, 107, 0.4);
            color: var(--rose);
        }

        .toast.success {
            border-color: rgba(0, 201, 167, 0.35);
            color: var(--teal);
        }

        /* ── RESPONSIVE ── */
        @media (max-width: 768px) {
            nav {
                padding: 0 20px;
            }

            .nav-links {
                display: none;
            }

            .hero {
                padding: 60px 20px 50px;
            }

            h1 {
                font-size: 56px;
            }

            .section {
                padding: 50px 20px;
            }

            .divider {
                margin: 0 20px;
            }

            .input-row {
                grid-template-columns: 1fr 1fr;
            }

            .stat-grid,
            .steps-wrap,
            .cplx-grid {
                grid-template-columns: 1fr 1fr;
            }

            .hero-stats {
                flex-direction: column;
                gap: 20px;
            }

            .hero-stat+.hero-stat {
                border-left: none;
                padding-left: 0;
                border-top: 1px solid var(--border);
                padding-top: 20px;
            }

            footer {
                flex-direction: column;
                gap: 12px;
                text-align: center;
            }
        }
    </style>
</head>

<body>
    <div class="glow-orb"></div>

    <!-- NAV -->
    <nav>
        <div class="nav-logo">
            <div class="dot"></div>
            KNAPSACK<span style="color:var(--teal)">ALGO</span>
        </div>
        <div class="nav-links">
            <a onclick="document.getElementById('visualizer').scrollIntoView({behavior:'smooth'})">Visualizer</a>
            <a onclick="document.getElementById('algorithm').scrollIntoView({behavior:'smooth'})">Algorithm</a>
            <a onclick="document.getElementById('complexity').scrollIntoView({behavior:'smooth'})">Complexity</a>
        </div>
        <div class="nav-pill">Greedy · O(n log n)</div>
    </nav>

    <!-- HERO -->
    <div class="hero">
        <div class="hero-eyebrow">Design &amp; Analysis of Algorithms</div>
        <h1>
            <span class="t1">Fractional</span>
            <span class="t2">Knapsack</span>
        </h1>
        <p class="hero-desc">Add resources, set your capacity, and watch the greedy algorithm find the maximum-value
            allocation — in real time.</p>
        <div class="hero-ctas">
            <button class="cta-primary"
                onclick="document.getElementById('visualizer').scrollIntoView({behavior:'smooth'})">▶ Try
                Visualizer</button>
            <button class="cta-secondary"
                onclick="document.getElementById('algorithm').scrollIntoView({behavior:'smooth'})">How It Works</button>
        </div>

        <div class="hero-stats">
            <div class="hero-stat">
                <div class="hero-stat-val">100%</div>
                <div class="hero-stat-lbl">Optimal guarantee</div>
            </div>
            <div class="hero-stat">
                <div class="hero-stat-val">O(n log n)</div>
                <div class="hero-stat-lbl">Time complexity</div>
            </div>
            <div class="hero-stat">
                <div class="hero-stat-val">O(n)</div>
                <div class="hero-stat-lbl">Space complexity</div>
            </div>
            <div class="hero-stat">
                <div class="hero-stat-val">Greedy</div>
                <div class="hero-stat-lbl">Algorithm paradigm</div>
            </div>
        </div>
    </div>

    <hr class="divider" />

    <!-- VISUALIZER -->
    <section class="section" id="visualizer">
        <div style="margin-bottom:36px">
            <div class="sec-label">Interactive Demo</div>
            <div class="sec-title">Knapsack Visualizer</div>
            <div class="sec-desc">Enter resources with their value and weight. Set capacity and solve to see the optimal
                allocation.</div>
        </div>

        <!-- Input panel -->
        <div class="vis-panel">
            <form action="KnapsackServlet" method="POST" style="margin:0">
                <input type="hidden" name="action" value="add" />
                <div class="input-row">
                    <div class="field">
                        <label>Resource Name</label>
                        <input name="name" type="text" placeholder="e.g. Gold" required />
                    </div>
                    <div class="field">
                        <label>Value</label>
                        <input name="value" type="number" placeholder="e.g. 500" min="0" required />
                    </div>
                    <div class="field">
                        <label>Weight</label>
                        <input name="weight" type="number" placeholder="e.g. 10" min="0.01" step="0.01" required />
                    </div>
                    <button type="submit" class="btn-add">+ Add</button>
                </div>
            </form>
            <div class="cap-row" style="margin-top:20px;">
                <form action="KnapsackServlet" method="POST" style="display:flex; align-items:center; gap:16px; width:100%;">
                    <input type="hidden" name="action" value="solve" />
                    <label>Knapsack Capacity</label>
                    <input name="capacity" type="number" placeholder="50" value="<%= capacityAttr != null ? capacityAttr : 50 %>" min="0.01" step="0.01" required />
                    <div class="spacer"></div>
                    <button type="submit" class="btn-solve" style="margin-right:10px;">▶ Solve</button>
                </form>
                <form action="KnapsackServlet" method="POST" style="margin:0;">
                    <input type="hidden" name="action" value="clear" />
                    <button type="submit" class="btn-clear">Clear All</button>
                </form>
            </div>
            <% if (errorMsg != null) { %>
                <div style="color:var(--rose); font-family:var(--mono); font-size:12px; margin-top:15px; text-align:center;">
                    Error: <%= errorMsg %>
                </div>
            <% } %>
        </div>

        <!-- Items table -->
        <div class="tbl-wrap">
            <table>
                <thead>
                    <tr>
                        <th>#</th>
                        <th>Resource</th>
                        <th>Value</th>
                        <th>Weight</th>
                        <th>Efficiency (V/W)</th>
                        <th>Action</th>
                    </tr>
                </thead>
                <tbody id="items-tbody">
                    <% if (items == null || items.isEmpty()) { %>
                        <tr>
                            <td colspan="6">
                                <div class="empty-msg">No resources yet — add some above ↑</div>
                            </td>
                        </tr>
                    <% } else { 
                        int count = 1;
                        for (Item item : items) { %>
                        <tr>
                            <td class="td-m" style="color:var(--muted)"><%= count++ %></td>
                            <td style="font-weight:700"><%= item.getName() %></td>
                            <td class="td-m"><%= String.format("%.2f", item.getValue()) %></td>
                            <td class="td-m"><%= String.format("%.2f", item.getWeight()) %></td>
                            <td class="td-ratio"><%= String.format("%.2f", item.getRatio()) %></td>
                            <td>
                                <form action="KnapsackServlet" method="POST" style="margin:0;">
                                    <input type="hidden" name="action" value="delete" />
                                    <input type="hidden" name="id" value="<%= item.getId() %>" />
                                    <button type="submit" class="del-btn">Remove</button>
                                </form>
                            </td>
                        </tr>
                    <% } } %>
                </tbody>
            </table>
        </div>

        <!-- Results -->
        <% if (knapsackResult != null) { 
            double wpct = Math.min(100.0, (knapsackResult.getWeightUsed() / capacityAttr) * 100);
            int solvedItems = 0;
            for(KnapsackResultItem rItem : knapsackResult.getItems()) {
                if(!"skipped".equals(rItem.getStatus())) solvedItems++;
            }
        %>
        <div class="results-section visible">
            <div style="margin:36px 0 20px">
                <div class="sec-label">Allocation Result</div>
                <div class="sec-title">Solution Output</div>
            </div>

            <div class="stat-grid">
                <div class="stat-card">
                    <div class="stat-val amber"><%= String.format("%.2f", knapsackResult.getTotalValue()) %></div>
                    <div class="stat-lbl">Maximum Value</div>
                </div>
                <div class="stat-card">
                    <div class="stat-val"><%= String.format("%.2f", knapsackResult.getWeightUsed()) %></div>
                    <div class="stat-lbl">Weight Used</div>
                </div>
                <div class="stat-card">
                    <div class="stat-val"><%= solvedItems %></div>
                    <div class="stat-lbl">Items Selected</div>
                </div>
                <div class="stat-card">
                    <div class="stat-val green">Optimal</div>
                    <div class="stat-lbl">Solution Quality</div>
                </div>
            </div>

            <div class="cap-bar-wrap">
                <div class="cap-bar-head">
                    <span>Capacity Utilization</span>
                    <strong><%= String.format("%.2f", knapsackResult.getWeightUsed()) %> / <%= capacityAttr %> units</strong>
                </div>
                <div class="cap-track">
                    <div class="cap-fill" style="width:<%= wpct %>%;"></div>
                </div>
            </div>

            <div class="r-items-grid">
                <% for (int i = 0; i < knapsackResult.getItems().size(); i++) {
                       KnapsackResultItem r = knapsackResult.getItems().get(i);
                       boolean isFull = "full".equals(r.getStatus());
                       boolean isPart = "partial".equals(r.getStatus());
                       String statCls = isFull ? "full" : (isPart ? "partial" : "skipped");
                       String fillCls = isFull ? "fill-full" : (isPart ? "fill-partial" : "");
                       String badge = isFull ? "<span class='r-badge badge-full'>100%</span>" 
                                           : (isPart ? "<span class='r-badge badge-partial'>" + String.format("%.0f", r.getFraction()*100) + "%</span>" 
                                                     : "<span class='r-badge badge-skip'>0%</span>");
                %>
                <div class="r-item animate <%= statCls %>" style="transform:none;opacity:1;">
                  <%= badge %>
                  <div class="r-name"><%= r.getOriginItem().getName() %></div>
                  <div class="r-stat">Value: <span><%= String.format("%.2f", r.getOriginItem().getValue()) %></span></div>
                  <div class="r-stat">Weight: <span><%= String.format("%.2f", r.getOriginItem().getWeight()) %></span></div>
                  <div class="r-stat">Ratio: <span><%= String.format("%.2f", r.getOriginItem().getRatio()) %></span></div>
                  <div class="r-stat">Added: <span>+<%= String.format("%.2f", r.getValueAdded()) %></span></div>
                  <div class="r-bar"><div class="r-bar-fill <%= fillCls %>" style="width:<%= String.format("%.1f", r.getFraction()*100) %>%; transition:none;"></div></div>
                </div>
                <% } %>
            </div>

            <div class="alloc-wrap">
                <table>
                    <thead>
                        <tr>
                            <th>Resource</th>
                            <th>Efficiency (V/W)</th>
                            <th>Weight Taken</th>
                            <th>Value Added</th>
                            <th>Fraction</th>
                            <th>Status</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% for (KnapsackResultItem r : knapsackResult.getItems()) { 
                            String statusColor = "full".equals(r.getStatus()) ? "#00E87A" : ("partial".equals(r.getStatus()) ? "var(--amber)" : "var(--muted)");
                            String statusTxt = "full".equals(r.getStatus()) ? "Full" : ("partial".equals(r.getStatus()) ? "Partial" : "Skipped");
                        %>
                        <tr>
                          <td style="font-weight:700"><%= r.getOriginItem().getName() %></td>
                          <td class="td-ratio"><%= String.format("%.2f", r.getOriginItem().getRatio()) %></td>
                          <td class="td-m"><%= String.format("%.2f", r.getWeightUsed()) %></td>
                          <td class="td-m" style="color:var(--amber)">+<%= String.format("%.2f", r.getValueAdded()) %></td>
                          <td class="td-m"><%= String.format("%.1f", r.getFraction()*100) %>%</td>
                          <td><span style="color:<%= statusColor %>;font-family:var(--mono);font-size:12px;font-weight:700"><%= statusTxt %></span></td>
                        </tr>
                        <% } %>
                    </tbody>
                </table>
            </div>
        </div>
        <% } %>
    </section>

    <hr class="divider" />

    <!-- ALGORITHM STEPS -->
    <section class="section" id="algorithm">
        <div style="margin-bottom:40px">
            <div class="sec-label">How It Works</div>
            <div class="sec-title">Algorithm Steps</div>
            <div class="sec-desc">The greedy paradigm — always pick the most efficient resource first. Provably optimal
                for the fractional case.</div>
        </div>
        <div class="steps-wrap">
            <div class="step-card">
                <div class="step-num">01</div>
                <div class="step-name">Compute Efficiency Ratio</div>
                <div class="step-text">For every resource, calculate how much value you receive per unit of weight. This
                    efficiency score drives every greedy decision.</div>
                <div class="step-formula">ratio = value ÷ weight</div>
            </div>
            <div class="step-card">
                <div class="step-num">02</div>
                <div class="step-name">Sort Descending</div>
                <div class="step-text">Sort all resources from the highest ratio to the lowest. This guarantees the most
                    valuable option is considered at every step.</div>
                <div class="step-formula">sort by ratio (high → low)</div>
            </div>
            <div class="step-card">
                <div class="step-num">03</div>
                <div class="step-name">Greedy Fill Loop</div>
                <div class="step-text">Iterate through the sorted list. Take each item fully if it fits. If not, take a
                    fraction to fill the remaining capacity, then stop.</div>
                <div class="step-formula">fraction = remaining ÷ weight</div>
            </div>
        </div>
    </section>

    <hr class="divider" />

    <!-- COMPLEXITY -->
    <section class="section" id="complexity">
        <div style="margin-bottom:40px">
            <div class="sec-label">Performance</div>
            <div class="sec-title">Complexity Analysis</div>
        </div>
        <div class="cplx-grid">
            <div class="cplx-card">
                <div class="cplx-val">O(n log n)</div>
                <div class="cplx-lbl">Time Complexity</div>
            </div>
            <div class="cplx-card">
                <div class="cplx-val">O(n)</div>
                <div class="cplx-lbl">Space Complexity</div>
            </div>
            <div class="cplx-card">
                <div class="cplx-val">100%</div>
                <div class="cplx-lbl">Optimal Guarantee</div>
            </div>
            <div class="cplx-card">
                <div class="cplx-val">Greedy</div>
                <div class="cplx-lbl">Algorithm Paradigm</div>
            </div>
        </div>
    </section>

    <!-- FOOTER -->
    <footer>
        <div class="foot-left">
            <span style="color:var(--teal)">⚖</span>
            <span><span class="teal">KnapsackAlgo</span> · Fractional Knapsack Visualizer</span>
        </div>
        <div class="foot-right">Design &amp; Analysis of Algorithms · Java · April 2026</div>
    </footer>

    <div class="toast" id="toast"></div>

    <!-- No JS required! Backend processing complete! -->
</body>

</html>