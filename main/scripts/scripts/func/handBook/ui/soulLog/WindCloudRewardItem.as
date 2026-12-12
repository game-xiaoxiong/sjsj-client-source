package func.handBook.ui.soulLog
{
   import cfg.Global;
   import data.GameData;
   import data.propData.PropBaseData;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import func.handBook.HandBookModule;
   import net.protocol.handBook.Send;
   import ui.prompt.PromptControl;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import utils.ColorTool;
   import utils.StringUtil;
   
   public class WindCloudRewardItem
   {
      
      private var m_content:MovieClip;
      
      private var m_txtValue:F_label;
      
      private var m_txtAttrDesc:F_label;
      
      private var m_txtAttrValue:F_label;
      
      private var m_btnGet:SimpleButton;
      
      private var m_mcGet:MovieClip;
      
      private var m_gridVec:Vector.<F_absGrid>;
      
      private var m_rewardId:int;
      
      private var m_status:int;
      
      public function WindCloudRewardItem(param1:MovieClip)
      {
         var _loc2_:int = 0;
         super();
         this.m_content = param1;
         m_txtValue = new F_label(this.m_content["fla_txtPointValue"]);
         m_txtAttrDesc = new F_label(this.m_content["fla_txtAttrDesc"]);
         m_txtAttrValue = new F_label(this.m_content["fla_txtAttrValue"]);
         m_txtAttrValue.visible = false;
         this.m_btnGet = this.m_content["fla_btnGet"] as SimpleButton;
         this.m_mcGet = this.m_content["fla_mcGet"];
         this.m_mcGet.visible = false;
         this.m_btnGet.addEventListener("click",getClick);
         m_gridVec = new Vector.<F_absGrid>();
         _loc2_ = 0;
         while(_loc2_ < 2)
         {
            m_gridVec.push(new F_absGrid(_loc2_,this.m_content["fla_mcReward" + _loc2_]));
            _loc2_++;
         }
         Global.g_LocalEvents.addEventListener("WIND_CLOUD_REWARD_UPDATE",getRewardUpdate);
      }
      
      private function getRewardUpdate(param1:LocalEvent) : void
      {
         if(int(param1.Parameter) == this.m_rewardId)
         {
            this.updateRewardStatus();
         }
      }
      
      private function getClick(param1:MouseEvent) : void
      {
         if(this.m_status == 1)
         {
            PromptControl.getInstance().autoDestroyText("奖励已领取");
            return;
         }
         if(this.m_status == 0)
         {
            PromptControl.getInstance().autoDestroyText("未达到领取条件");
            return;
         }
         Send.sendGetWindCloudReward(this.m_rewardId);
      }
      
      public function resetData(param1:Object) : void
      {
         var _loc5_:int = 0;
         var _loc3_:Array = null;
         var _loc7_:PropBaseData = null;
         this.m_rewardId = int(param1["ID"]);
         this.m_txtAttrDesc.text = param1["Name"];
         var _loc6_:int = int(param1["SectVal"]);
         var _loc4_:int = HandBookModule.getInstance().getAllSoulSectTotalPoint();
         this.m_btnGet.filters = null;
         if(_loc4_ >= _loc6_)
         {
            this.m_status = 2;
            this.m_txtValue.htmlText = "(<font color=\'#FCCA00\'>" + _loc4_ + "</font>/" + _loc6_ + ")";
         }
         else
         {
            this.m_status = 0;
            this.m_btnGet.filters = ColorTool.FILTER_GREY_COLOR;
            this.m_txtValue.htmlText = "(<font color=\'#FF0000\'>" + _loc4_ + "</font>/" + _loc6_ + ")";
         }
         var _loc2_:Array = StringUtil.extractStringToArray(param1["Reward"],";");
         _loc5_ = 0;
         while(_loc5_ < _loc2_.length)
         {
            _loc3_ = StringUtil.extractStringToIntArray(_loc2_[_loc5_]);
            _loc7_ = GameData.g_propList.getProp(_loc3_[0]);
            if(_loc7_)
            {
               _loc7_.curHeapNum = _loc3_[1];
            }
            this.m_gridVec[_loc5_].addOrUpdateIcon(_loc7_);
            _loc5_++;
         }
         this.updateRewardStatus();
      }
      
      private function updateRewardStatus() : void
      {
         var _loc1_:Boolean = HandBookModule.getInstance().windCloudRewardData[this.m_rewardId] == 1;
         this.m_btnGet.visible = !_loc1_;
         this.m_mcGet.visible = _loc1_;
         if(_loc1_)
         {
            this.m_status = 1;
         }
      }
      
      public function set visible(param1:Boolean) : void
      {
         this.m_content.visible = param1;
      }
   }
}

