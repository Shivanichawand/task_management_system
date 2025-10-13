class WorklogsController < ApplicationController
	# before_action :set_worklog, only: %i[update destroy]
	# before_action :set_user, only: %i[index new create]

	def index
		@from = params[:from]
		@to = params[:to]
		@user = User.all
		@summary = @user.daily_summary(@from, @to)
	end

	def new
		@worklog = @user.worklogs.new
	end

	def create
		@worklog = User.worklogs.new(worklog_params)
		if @worklog.save
			# render json: [data: @user], notice: "Worklog create Successfully"
			redirect_to user_worklogs_path(@wuser), notice: "Worklog create Successfully"

		else
			render :new, json: [message: "Worklog is not created"], status: :unprocessable_entity
		end
	end

	def show
	end

	def edit;
	end

	def update
		if @worklog.update(worklog_params)
			# render json: [data: @worklog.user], notice "Update Successfully"
			redirect_to user_worklogs_path(@worklog.user), notice: "Updated Successfully"

		else
			render :edit, json: [message: "Worklog is not update"], status: :unprocessable_entity
		end
	end

	def destroy
		@worklog.destroy
		# render json: [message: "Worklog is deleted Successfully"]
		redirect_to user_worklogs_path(@worklog.user), notice: "Deleted Successfully"
	end

	private

	# def set_user
	# 	@user = User.find(params[:user_id])
	# end

	# def set_worklog
	# 	@worklog = Worklog.find(params[:id])
	# end

	def worklog_params
		params.require(:worklog).permit(:date, :time, :notes)
	end
end
