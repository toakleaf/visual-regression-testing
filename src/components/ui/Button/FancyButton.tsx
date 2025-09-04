import React from 'react'
import './FancyButton.css'

interface FancyButtonProps {
  children: React.ReactNode
  variant?: 'primary' | 'secondary' | 'danger'
  size?: 'small' | 'medium' | 'large'
  disabled?: boolean
  loading?: boolean
  onClick?: () => void
}

export const FancyButton: React.FC<FancyButtonProps> = ({
  children,
  variant = 'primary',
  size = 'medium',
  disabled = false,
  loading = false,
  onClick,
}) => {
  return (
    <button
      className={`fancy-button fancy-button--${variant} fancy-button--${size} ${
        loading ? 'fancy-button--loading' : ''
      }`}
      disabled={disabled || loading}
      onClick={onClick}
    >
      {loading && <div className="fancy-button__spinner" />}
      <span className="fancy-button__content">{children}</span>
    </button>
  )
}

export default FancyButton