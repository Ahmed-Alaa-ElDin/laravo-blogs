FROM docker.io/library/ghost:6-alpine

# Apply Laravo-branded Ghost core email templates
COPY customizations/emails/base-styles.hbs /var/lib/ghost/current/core/server/lib/email-rendering/partials/base-styles.hbs
COPY customizations/emails/members/ /var/lib/ghost/current/core/server/services/members/emails/
