export const EMAIL_PATTERN = /^[a-z0-9](?:[a-z0-9._%+-]{0,62}[a-z0-9])?@[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?(?:\.[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?)+$/i;

export function normalizarCorreo(value: string | null | undefined): string {
    return (value || '').trim().toLowerCase();
}

export function correoValido(value: string | null | undefined): boolean {
    const correo = normalizarCorreo(value);
    return correo.length <= 50 && !correo.includes('..') && EMAIL_PATTERN.test(correo);
}

export function textoLimpio(value: string | null | undefined): string {
    return (value || '').trim().replace(/\s+/g, ' ');
}
