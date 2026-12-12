package func.fireWork
{
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.filters.GlowFilter;
   import flash.text.TextField;
   import func.TaoBaoPlan.AvatarItem;
   import func.TaoBaoPlan.TaoBaoPlanControl;
   import uiComponent.grid.F_absGrid;
   import utils.CommonUtils;
   import utils.DateManage;
   import utils.LinkUtils;
   
   public class CardItem
   {
      
      private var m_content:MovieClip;
      
      private var m_index:int;
      
      private var m_mcItem:MovieClip;
      
      private var filter:Array = [new GlowFilter(16777215,0.4,20,20,6,1,true)];
      
      private var frame:int = 1;
      
      private var m_txtTitle:TextField;
      
      private var m_txtDesc:TextField;
      
      private var m_txtProgress:TextField;
      
      private var m_txtTime:TextField;
      
      private var m_mcType:MovieClip;
      
      private var m_grid1:F_absGrid;
      
      private var m_grid2:F_absGrid;
      
      private var m_btnGo:SimpleButton;
      
      private var m_btnGetReward:SimpleButton;
      
      private var m_btnCollecting:SimpleButton;
      
      private var m_mcHad:MovieClip;
      
      private var m_mcAvatar:Vector.<AvatarItem>;
      
      private var m_data:Object;
      
      private var _reward1:Array;
      
      private var _reward2:Array;
      
      private var _reward3:Array;
      
      private var m_quality:int = 2;
      
      private var m_rewardState:int = 0;
      
      private var m_leftTime:int;
      
      private var m_list:Array = [];
      
      private var m_soulList:Array;
      
      private var m_soulData:Object;
      
      public function CardItem(param1:MovieClip, param2:int)
      {
         super();
         m_content = param1;
         m_index = param2;
         initUI();
      }
      
      private function initUI() : void
      {
         var _loc1_:int = 0;
         m_mcItem = m_content["fla_mcItem"];
         m_txtTitle = m_mcItem["fla_txtTaskTitle"];
         m_txtDesc = m_mcItem["fla_txtTaskDesc"];
         m_txtProgress = m_mcItem["fla_txtTaskProgress"];
         m_txtTime = m_mcItem["fla_txtTaskTime"];
         m_mcType = m_mcItem["fla_mcTaskType"];
         m_mcType.gotoAndStop(1);
         m_grid1 = new F_absGrid(0,m_mcItem["fla_grid1"]);
         m_grid2 = new F_absGrid(0,m_mcItem["fla_grid2"]);
         m_mcAvatar = new Vector.<AvatarItem>();
         _loc1_ = 0;
         while(_loc1_ < 3)
         {
            m_mcAvatar.push(new AvatarItem(m_mcItem["fla_mcItem" + (_loc1_ + 1)],_loc1_,m_index));
            if(m_index == 1)
            {
               m_mcAvatar[_loc1_].visible = true;
            }
            else
            {
               m_mcAvatar[_loc1_].visible = false;
            }
            _loc1_++;
         }
         m_txtDesc.visible = m_index != 1;
         m_txtProgress.visible = m_index != 1;
         m_txtTime.visible = m_index == 1;
         m_content.addEventListener("mouseOver",onMouseOver);
         m_content.addEventListener("mouseOut",onMouseOut);
         m_btnGo = m_mcItem["fla_btnGo"];
         m_btnGo.addEventListener("click",onGo);
         m_btnGetReward = m_mcItem["fla_btnGetReward"];
         m_btnGetReward.addEventListener("click",onGetReward);
         m_btnCollecting = m_mcItem["fla_btnCollecting"];
         m_btnCollecting.addEventListener("click",onCollect);
         m_btnCollecting.visible = false;
         m_mcHad = m_mcItem["fla_mcHad"];
      }
      
      private function onGo(param1:MouseEvent) : void
      {
         var _loc3_:Array = null;
         var _loc2_:Object = null;
         if(m_index == 1)
         {
            _loc3_ = [];
            _loc3_ = TaoBaoPlanControl.getInstance().m_selectSouList1;
            FireWorkSend.requestDispatchSoul(_loc3_[0],_loc3_[1],_loc3_[2]);
         }
         else
         {
            _loc2_ = FireWorkControl.getInstance().getTaskDataById(m_list[m_index - 2][0]);
            LinkUtils.gotoTask(int(_loc2_["goType"]),int(_loc2_["GoParam"]));
            FireWorkControl.getInstance().closePanel();
            FireWorkControl.getInstance().closeEnterPanel();
         }
      }
      
      private function onGetReward(param1:MouseEvent) : void
      {
         if(m_index == 1)
         {
            FireWorkSend.requestTaskReward(0,0);
         }
         else
         {
            FireWorkSend.requestTaskReward(1,m_index - 1);
         }
      }
      
      private function onCollect(param1:MouseEvent) : void
      {
      }
      
      private function AnimationStart() : void
      {
         m_content.visible = true;
         m_content.addEventListener("enterFrame",onEnterFrame);
         m_content.gotoAndStop(1);
         frame = 1;
      }
      
      protected function onEnterFrame(param1:Event) : void
      {
         if(frame == m_content.totalFrames)
         {
            m_content.gotoAndStop(m_content.totalFrames);
            m_content.removeEventListener("enterFrame",onEnterFrame);
         }
         else
         {
            frame += 1;
            m_content.gotoAndStop(frame);
         }
      }
      
      public function refreshTime() : void
      {
         var _loc2_:int = DateManage.getInstance().getTime().time / 1000;
         var _loc1_:int = m_leftTime - _loc2_;
         m_txtTime.text = "剩余时间：" + this.getTimeEnd(_loc1_);
         if(m_index == 1)
         {
            m_txtTime.visible = _loc1_ > 0;
            m_btnCollecting.visible = _loc1_ > 0;
            m_btnGetReward.visible = _loc1_ <= 0 && FireWorkControl.getInstance().m_dispatchReward == 0;
            m_rewardState = _loc1_ <= 0 && FireWorkControl.getInstance().m_dispatchReward == 0;
         }
         else
         {
            m_btnGetReward.visible = m_rewardState == 1;
         }
      }
      
      public function update() : void
      {
         var _loc1_:Object = null;
         var _loc2_:PropBaseData = null;
         var _loc7_:PropBaseData = null;
         var _loc4_:Array = null;
         _loc4_ = null;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         frame = 1;
         m_btnGo.visible = true;
         m_list = FireWorkControl.getInstance().m_taskRewardList;
         m_leftTime = FireWorkControl.getInstance().m_endTime;
         m_soulData = FireWorkControl.getInstance().getTaskDataById(1);
         if(m_list.length > 0)
         {
            if(m_index != 1)
            {
               _loc1_ = FireWorkControl.getInstance().getTaskDataById(m_list[m_index - 2][0]);
               m_txtTitle.text = _loc1_["Title"];
               m_txtDesc.text = _loc1_["Desc"];
               m_txtProgress.text = "(" + m_list[m_index - 2][1] + "/" + _loc1_["Progress"] + ")";
               _loc4_ = CommonUtils.readRewardArrFromXML(_loc1_["RewardList"]);
               _loc2_ = _loc4_[0];
               _loc7_ = _loc4_[1];
               m_rewardState = m_list[m_index - 2][2] == 0 && int(m_list[m_index - 2][1]) >= int(_loc1_["Progress"]);
               m_mcHad.visible = m_list[m_index - 2][2] == 1 && int(m_list[m_index - 2][1]) >= int(_loc1_["Progress"]);
               m_btnGo.visible = m_list[m_index - 2][2] == 0 && int(m_list[m_index - 2][1]) < int(_loc1_["Progress"]);
            }
            else
            {
               m_txtTitle.text = m_soulData["STaskTitle"];
               _loc4_ = CommonUtils.readRewardArrFromXML(m_soulData["STaskReward"]);
               _loc2_ = _loc4_[0];
               _loc7_ = _loc4_[1];
               m_mcHad.visible = FireWorkControl.getInstance().m_dispatchReward;
            }
            m_grid1.addOrUpdateIcon(_loc2_);
            m_grid2.addOrUpdateIcon(_loc7_);
         }
         this.refreshTime();
         m_soulList = [];
         m_soulList.push(FireWorkControl.getInstance().m_soulId1,FireWorkControl.getInstance().m_soulId2,FireWorkControl.getInstance().m_soulId3);
         _loc5_ = 0;
         while(_loc5_ < 3)
         {
            m_mcAvatar[_loc5_].update(m_soulList,m_quality,m_rewardState,m_leftTime);
            _loc5_++;
         }
         var _loc3_:Array = m_soulList;
         if(_loc3_ != null && m_index == 1)
         {
            _loc6_ = 0;
            while(_loc6_ < _loc3_.length)
            {
               if(_loc3_[_loc6_] != "" || _loc3_[_loc6_] != 0)
               {
                  m_btnGo.visible = false;
               }
               _loc6_++;
            }
         }
         m_content.gotoAndStop(m_content.totalFrames);
      }
      
      private function onMouseOver(param1:MouseEvent) : void
      {
         m_content.filters = filter;
      }
      
      private function onMouseOut(param1:MouseEvent) : void
      {
         m_content.filters = null;
      }
      
      private function getTimeEnd(param1:int) : String
      {
         var _loc4_:int = param1 % 60;
         var _loc3_:int = param1 / 60 % 60;
         var _loc2_:String = "";
         var _loc5_:String = "00";
         var _loc6_:String = "";
         if(_loc3_ > 0)
         {
            if(_loc3_.toString().length == 1)
            {
               _loc5_ = "0" + _loc3_.toString();
            }
            else
            {
               _loc5_ = _loc3_.toString();
            }
         }
         if(_loc4_ > 0)
         {
            if(_loc4_.toString().length == 1)
            {
               _loc2_ = "0" + _loc4_.toString();
            }
            else
            {
               _loc2_ = _loc4_.toString();
            }
         }
         else
         {
            _loc2_ = "00";
         }
         _loc6_ = _loc5_ + ":" + _loc2_;
         if(param1 <= 0)
         {
            _loc6_ = "0";
         }
         return _loc6_;
      }
   }
}

