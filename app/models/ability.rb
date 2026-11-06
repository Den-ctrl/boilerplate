# frozen_string_literal: true

# CanCanCan permissions.
# See https://github.com/CanCanCommunity/cancancan/blob/develop/docs/define_check_abilities.md
class Ability
  include CanCan::Ability

  def initialize(user)
    return if user.blank?

    can :manage, :all if user.has_role?(:admin)
  end
end
