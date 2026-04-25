class Reservation < ApplicationRecord
  belongs_to :user
  belongs_to :room

  validates :start_date, :end_date, :person_count, presence: true
  validates :person_count, numericality: { greater_than_or_equal_to: 1 }
  # チェックアウトはチェックインより後であることの簡易検証
  validate :end_date_after_start_date
  validate :date_not_before_today

  # 合計金額を計算するメソッド
  def total_price
    # (終了日 - 開始日) で日数を取得。0日の場合は日帰りとして1日計算にするなど調整可能
    stay_days = (end_date - start_date).to_i
    stay_days = 1 if stay_days < 1 # 最低1日分
    
    # 宿泊日数 × 施設の料金
    stay_days * room.price
  end

  private

  def end_date_after_start_date
    return if start_date.blank? || end_date.blank?
    if end_date <= start_date
      errors.add(:end_date, "はチェックイン日より後の日付を選択してください")
    end
  end

  def date_not_before_today
    return if start_date.blank?
    if start_date < Date.today
      errors.add(:start_date, "は今日以降の日付を選択してください")
    end
  end
end
