package func.TaoBaoPlan
{
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.filters.GlowFilter;
   import flash.text.TextField;
   import uiComponent.grid.F_absGrid;
   import utils.CommonUtils;
   import utils.DateManage;
   
   public class CardItem
   {
      
      private var m_content:MovieClip;
      
      private var m_index:int;
      
      private var m_mcItem:MovieClip;
      
      private var filter:Array = [new GlowFilter(16777215,0.4,20,20,6,1,true)];
      
      private var frame:int = 1;
      
      private var m_txtDesc:TextField;
      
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
      
      private var m_quality:int = 1;
      
      private var m_rewardState:int = 1;
      
      private var m_leftTime:int;
      
      private var m_list:Array = [];
      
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
         m_txtDesc = m_mcItem["fla_txtTaskDesc"];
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
            _loc1_++;
         }
         m_content.addEventListener("mouseOver",onMouseOver);
         m_content.addEventListener("mouseOut",onMouseOut);
         m_btnGo = m_mcItem["fla_btnGo"];
         m_btnGo.addEventListener("click",onGo);
         m_btnGetReward = m_mcItem["fla_btnGetReward"];
         m_btnGetReward.addEventListener("click",onGetReward);
         m_btnCollecting = m_mcItem["fla_btnCollecting"];
         m_btnCollecting.addEventListener("click",onCollect);
         m_mcHad = m_mcItem["fla_mcHad"];
         m_data = TaoBaoPlanControl.getInstance().g_treeArr;
         _reward1 = CommonUtils.readRewardArrFromXML(m_data["TaskReward1"]);
         _reward2 = CommonUtils.readRewardArrFromXML(m_data["TaskReward2"]);
         _reward3 = CommonUtils.readRewardArrFromXML(m_data["TaskReward3"]);
      }
      
      private function onGo(param1:MouseEvent) : void
      {
         var _loc2_:Array = [];
         switch(m_index - 1)
         {
            case 0:
               _loc2_ = TaoBaoPlanControl.getInstance().m_selectSouList1;
               break;
            case 1:
               _loc2_ = TaoBaoPlanControl.getInstance().m_selectSouList2;
               break;
            case 2:
               _loc2_ = TaoBaoPlanControl.getInstance().m_selectSouList3;
               break;
            case 3:
               _loc2_ = TaoBaoPlanControl.getInstance().m_selectSouList4;
         }
         TaoBaoPlanSend.requestDispatchSoul(m_index,_loc2_);
      }
      
      private function onGetReward(param1:MouseEvent) : void
      {
         TaoBaoPlanSend.requestTaskReward(m_index);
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
         m_txtTime.visible = _loc1_ > 0;
         m_btnCollecting.visible = _loc1_ > 0;
         m_btnGetReward.visible = _loc1_ <= 0 && m_rewardState == 0;
      }
      
      public function update() : void
      {
         var _loc4_:int = 0;
         _loc4_ = 0;
         var _loc5_:int = 0;
         var _loc2_:PropBaseData = null;
         var _loc6_:PropBaseData = null;
         _loc2_ = null;
         _loc6_ = null;
         _loc2_ = null;
         _loc6_ = null;
         frame = 1;
         m_btnGo.visible = true;
         m_list = TaoBaoPlanControl.getInstance().m_taskList;
         var _loc1_:Array = [];
         _loc4_ = 0;
         while(_loc4_ < m_list.length)
         {
            if(m_list[_loc4_][0] == m_index)
            {
               _loc1_ = m_list[_loc4_];
            }
            _loc4_++;
         }
         m_quality = _loc1_[1];
         m_rewardState = _loc1_[5];
         m_leftTime = _loc1_[3];
         m_txtDesc.text = "前往" + TaoBaoPlanControl.getInstance().getTaskByQuality(_loc1_[1],_loc1_[2]) + "进行采集";
         this.refreshTime();
         _loc4_ = 0;
         while(_loc4_ < 3)
         {
            m_mcAvatar[_loc4_].update(_loc1_[4],m_quality,m_rewardState,m_leftTime);
            _loc4_++;
         }
         var _loc3_:Array = _loc1_[4];
         m_mcType.gotoAndStop(m_quality);
         if(_loc3_ != null)
         {
            _loc5_ = 0;
            while(_loc5_ < _loc3_.length)
            {
               if(_loc3_[_loc5_] != "" || _loc3_[_loc5_] != 0)
               {
                  m_btnGo.visible = false;
               }
               _loc5_++;
            }
         }
         if(m_btnGo.visible == true && TaoBaoPlanControl.getInstance()._isClip == true)
         {
            AnimationStart();
         }
         else
         {
            m_content.gotoAndStop(m_content.totalFrames);
         }
         m_mcHad.visible = m_rewardState == 1;
         if(m_quality == 1)
         {
            m_mcAvatar[0].visible = true;
            m_mcAvatar[1].visible = false;
            m_mcAvatar[2].visible = false;
            m_mcAvatar[0].x = 35;
            _loc2_ = _reward1[0];
            _loc6_ = _reward1[1];
            m_grid1.addOrUpdateIcon(_loc2_);
            m_grid2.addOrUpdateIcon(_loc6_);
         }
         if(m_quality == 2)
         {
            m_mcAvatar[0].visible = true;
            m_mcAvatar[1].visible = true;
            m_mcAvatar[2].visible = false;
            m_mcAvatar[0].x = 6;
            m_mcAvatar[1].x = 60;
            _loc2_ = _reward2[0];
            _loc6_ = _reward2[1];
            m_grid1.addOrUpdateIcon(_loc2_);
            m_grid2.addOrUpdateIcon(_loc6_);
         }
         if(m_quality == 3)
         {
            m_mcAvatar[0].visible = true;
            m_mcAvatar[1].visible = true;
            m_mcAvatar[2].visible = true;
            m_mcAvatar[0].x = -15;
            m_mcAvatar[1].x = 35;
            m_mcAvatar[2].x = 85;
            _loc2_ = _reward3[0];
            _loc6_ = _reward3[1];
            m_grid1.addOrUpdateIcon(_loc2_);
            m_grid2.addOrUpdateIcon(_loc6_);
         }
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

