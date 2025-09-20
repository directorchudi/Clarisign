;; ClarisSign - Decentralized Identity Contract
;; Define error messages
(define-constant ERR-IDENTITY-EXISTS (err "Identity already exists"))
(define-constant ERR-IDENTITY-NOT-FOUND (err "Identity not found"))
(define-constant ERR-INVALID-DISPLAY-NAME (err "Invalid display name: must be between 3 and 50 characters"))
(define-constant ERR-INVALID-EMAIL-ADDRESS (err "Invalid email address: must be between 5 and 100 characters and contain '@' and '.'"))
(define-constant ERR-INVALID-AVATAR-URL (err "Invalid avatar URL: must be a valid URL string"))

;; Define the data map for storing identity information
(define-map identities principal
  {
    display-name: (string-ascii 50),
    email-address: (string-ascii 100),
    avatar-image: (optional (string-utf8 256))
  }
)

;; Define a data var to keep track of the number of registered identities
(define-data-var identity-count uint u0)

;; Function to validate display name
(define-private (validate-display-name (display-name (string-ascii 50)))
  (let
    (
      (name-length (len display-name))
    )
    (and (>= name-length u3) (<= name-length u50))
  )
)

;; Function to validate email address
(define-private (validate-email-address (email-address (string-ascii 100)))
  (let
    (
      (email-length (len email-address))
      (contains-at (is-some (index-of email-address "@")))
      (contains-dot (is-some (index-of email-address ".")))
    )
    (and (>= email-length u5) (<= email-length u100) contains-at contains-dot)
  )
)

;; Function to register a new identity
(define-public (register-identity (display-name (string-ascii 50)) (email-address (string-ascii 100)))
  (let
    (
      (caller-principal tx-sender)
      (safe-display-name (as-max-len? display-name u50))
      (safe-email-address (as-max-len? email-address u100))
    )
    (asserts! (is-none (map-get? identities caller-principal)) ERR-IDENTITY-EXISTS)
    (asserts! (is-some safe-display-name) ERR-INVALID-DISPLAY-NAME)
    (asserts! (is-some safe-email-address) ERR-INVALID-EMAIL-ADDRESS)
    (asserts! (validate-display-name (unwrap-panic safe-display-name)) ERR-INVALID-DISPLAY-NAME)
    (asserts! (validate-email-address (unwrap-panic safe-email-address)) ERR-INVALID-EMAIL-ADDRESS)
    (map-set identities caller-principal
      {
        display-name: (unwrap-panic safe-display-name),
        email-address: (unwrap-panic safe-email-address),
        avatar-image: none
      }
    )
    (var-set identity-count (+ (var-get identity-count) u1))
    (ok true)
  )
)

;; Function to update identity profile
(define-public (update-identity-profile (new-display-name (string-ascii 50)) (new-email-address (string-ascii 100)))
  (let
    (
      (caller-principal tx-sender)
      (safe-display-name (as-max-len? new-display-name u50))
      (safe-email-address (as-max-len? new-email-address u100))
    )
    (asserts! (is-some (map-get? identities caller-principal)) ERR-IDENTITY-NOT-FOUND)
    (asserts! (is-some safe-display-name) ERR-INVALID-DISPLAY-NAME)
    (asserts! (is-some safe-email-address) ERR-INVALID-EMAIL-ADDRESS)
    (asserts! (validate-display-name (unwrap-panic safe-display-name)) ERR-INVALID-DISPLAY-NAME)
    (asserts! (validate-email-address (unwrap-panic safe-email-address)) ERR-INVALID-EMAIL-ADDRESS)
    (map-set identities caller-principal
      (merge (unwrap-panic (map-get? identities caller-principal))
        {
          display-name: (unwrap-panic safe-display-name),
          email-address: (unwrap-panic safe-email-address)
        }
      )
    )
    (ok true)
  )
)

;; Function to set avatar image
(define-public (set-avatar-image (avatar-url (string-utf8 256)))
  (let
    (
      (caller-principal tx-sender)
      (safe-avatar-url (as-max-len? avatar-url u256))
    )
    (asserts! (is-some (map-get? identities caller-principal)) ERR-IDENTITY-NOT-FOUND)
    (asserts! (is-some safe-avatar-url) ERR-INVALID-AVATAR-URL)
    (map-set identities caller-principal
      (merge (unwrap-panic (map-get? identities caller-principal))
        { avatar-image: safe-avatar-url }
      )
    )
    (ok true)
  )
)

;; Read-only function to get identity information
(define-read-only (get-identity-info (identity-principal principal))
  (map-get? identities identity-principal)
)

;; Read-only function to get the total number of registered identities
(define-read-only (get-identity-count)
  (var-get identity-count)
)

;; Function to check if an identity is registered
(define-read-only (is-identity-registered (identity-principal principal))
  (is-some (map-get? identities identity-principal))
)