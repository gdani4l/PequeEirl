import { DOCUMENT } from '@angular/common';
import { Inject, Injectable } from '@angular/core';

export type Theme = 'light' | 'dark';

@Injectable({ providedIn: 'root' })
export class ThemeService {
    private readonly storageKey = 'peque-theme';
    private currentTheme: Theme;

    constructor(@Inject(DOCUMENT) private document: Document) {
        const saved = localStorage.getItem(this.storageKey);
        const preferred: Theme = window.matchMedia?.('(prefers-color-scheme: dark)').matches ? 'dark' : 'light';
        this.currentTheme = saved === 'dark' || saved === 'light' ? saved : preferred;
        this.applyTheme();
    }

    get theme(): Theme {
        return this.currentTheme;
    }

    toggle(): Theme {
        this.currentTheme = this.currentTheme === 'dark' ? 'light' : 'dark';
        localStorage.setItem(this.storageKey, this.currentTheme);
        this.applyTheme();
        return this.currentTheme;
    }

    private applyTheme(): void {
        this.document.documentElement.dataset['theme'] = this.currentTheme;
        this.document.documentElement.style.colorScheme = this.currentTheme;
        window.dispatchEvent(new CustomEvent('peque-theme-change', { detail: this.currentTheme }));
    }
}
