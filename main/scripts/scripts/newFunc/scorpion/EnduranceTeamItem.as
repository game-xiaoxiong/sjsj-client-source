package newFunc.scorpion
{
   import cfg.Global;
   import control.RenderControl;
   import control.data.DataActionControl;
   import control.prompt.PromptWindowControl;
   import data.PlayerData;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.filters.GlowFilter;
   import render.role.Player4Story;
   import ui.activity.PromptMsgCanCallBack;
   
   public class EnduranceTeamItem
   {
      
      private var m_index:int;
      
      private var m_content:MovieClip;
      
      private var m_select:MovieClip;
      
      private var m_container:MovieClip;
      
      private var actionList:Array = [70001,70002,70003,70004];
      
      private var filter:Array = [new GlowFilter(16777215,0.5,5,5,6,1,true)];
      
      private var m_playerData:PlayerData;
      
      private var m_playerImage:Player4Story;
      
      private var m_teamId:int;
      
      private var m_mileage:int;
      
      public function EnduranceTeamItem(param1:MovieClip, param2:int)
      {
         super();
         m_content = param1;
         m_index = param2;
         m_select = m_content["fla_mcSelect"];
         m_select.visible = false;
         m_container = m_content["fla_mcContainer"];
         m_container.x = 40;
         m_container.y = 140;
         m_playerData = new PlayerData();
         m_playerImage = new Player4Story(Global.g_ResourcesManager,DataActionControl.getInstance(),RenderControl.getInstance());
         m_playerImage.stopRenderShadowAndName(true);
         m_playerImage.showName = false;
         m_container.addChild(m_playerImage);
         m_content.addEventListener("click",onClick);
         m_content.addEventListener("mouseOver",onMouseOver);
         m_content.addEventListener("mouseOut",onMouseOut);
         m_content.x = 0;
         m_container.filters = null;
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         var _loc6_:int = 0;
         var _loc5_:PromptMsgCanCallBack = null;
         var _loc4_:PromptMsgCanCallBack = null;
         var _loc7_:PromptMsgCanCallBack = null;
         _loc7_ = null;
         var _loc2_:int = scorpionControl.getInstance().m_teamId;
         var _loc3_:String = scorpionControl.getInstance().teamNameList[m_index];
         if(scorpionControl.getInstance().isFinishMileage(_loc2_))
         {
            if(m_index + 1 != _loc2_)
            {
               _loc6_ = scorpionControl.getInstance().getMileageByTeamId(m_index + 1);
               if(_loc6_ >= scorpionControl.getInstance().m_totalMileage)
               {
                  _loc5_ = new PromptMsgCanCallBack("<font color=\'#0033FF\'>" + (m_index + 1) + "</font>号车队已经抵达终点，去助力其他车队吧~","系统提示",3);
                  _loc5_.yesLabel = "我知道了";
                  PromptWindowControl.getInstance().prompt(_loc5_);
                  return;
               }
               if(!scorpionControl.getInstance().m_alert1)
               {
                  _loc4_ = new PromptMsgCanCallBack("你确认选择为<font color=\'#0033FF\'>" + (m_index + 1) + "</font>号<font color=\'#0033FF\'>" + _loc3_ + "</font>车队助力吗?","系统提示",2,onGo);
                  _loc4_.noCallBack = onNoCallBack;
                  _loc4_.closeCallBack = onNoCallBack;
                  _loc4_.checkLabel = "本次登录不再提示";
                  _loc4_.checkBoxCallBack = onCheckBoxCallBack;
                  _loc4_.noLabel = "取消";
                  PromptWindowControl.getInstance().prompt(_loc4_);
               }
               else
               {
                  this.onGo();
               }
            }
         }
         else if(m_index + 1 != _loc2_)
         {
            if(_loc2_ == -1)
            {
               _loc7_ = new PromptMsgCanCallBack("拉力赛已经结束了~","系统提示",3);
            }
            else
            {
               _loc7_ = new PromptMsgCanCallBack("你支援的<font color=\'#0033FF\'>" + _loc2_ + "</font>号车队还没有抵达终点，不可以去助力其他车队哦~","系统提示",3);
            }
            _loc7_.yesLabel = "我知道了";
            PromptWindowControl.getInstance().prompt(_loc7_);
         }
      }
      
      private function onGo() : void
      {
         scorpionControl.getInstance().m_helpTeamId = m_index + 1;
         scorpionControl.getInstance().updateEnduranceRaceData();
      }
      
      public function resetData(param1:int) : void
      {
         if(param1 > scorpionControl.getInstance().m_totalMileage)
         {
            param1 = scorpionControl.getInstance().m_totalMileage;
         }
         m_mileage = param1 * 930;
      }
      
      private function onMouseOver(param1:MouseEvent) : void
      {
         m_select.visible = true;
         m_container.filters = filter;
      }
      
      private function onMouseOut(param1:MouseEvent) : void
      {
         m_select.visible = false;
         m_container.filters = null;
         this.updateSelect();
      }
      
      public function updateSelect() : void
      {
         m_select.visible = false;
         m_container.filters = null;
         if(scorpionControl.getInstance().m_helpTeamId == -1)
         {
            if(m_index + 1 == m_teamId)
            {
               m_select.visible = true;
               m_container.filters = filter;
            }
         }
         else if(m_index + 1 == scorpionControl.getInstance().m_helpTeamId)
         {
            m_select.visible = true;
            m_container.filters = filter;
         }
      }
      
      public function update() : void
      {
         m_teamId = scorpionControl.getInstance().m_teamId;
         var _loc1_:int = scorpionControl.getInstance().m_totalMileage;
         m_content.x = (m_mileage / _loc1_).toFixed();
         this.updateSelect();
         this.updateAnimation();
      }
      
      public function updateAnimation() : void
      {
         m_playerImage.reset(m_playerData);
         var _loc1_:int = int(actionList[m_index]);
         RenderControl.getInstance().addItem(m_playerImage);
         m_playerImage.addEffect(_loc1_,_loc1_,2,"ACT_movie");
      }
      
      private function onNoCallBack() : void
      {
      }
      
      private function onCheckBoxCallBack(param1:Boolean) : void
      {
         scorpionControl.getInstance().m_alert1 = param1;
      }
   }
}

