package ui.shortcut
{
   import animation.ITween;
   import cfg.Global;
   import control.buff.BuffControl;
   import control.buff.client.BuffLimitMoveToStop;
   import control.compete.CompeteViewControl;
   import data.GameData;
   import event.GameEvent;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.events.Event;
   import ui.commonComponent.CommonSubUI;
   import ui.movetostop.MoveToStopControll;
   import utils.DateManage;
   import wx.core.UIComponent;
   
   public class ShortCutMoveToStop extends CommonSubUI implements ITween
   {
      
      private const BEFOR_GAME:int = 0;
      
      private const IN_GAME_MOVE:int = 1;
      
      private const IN_GAME_STOP:int = 2;
      
      private const AFTER_GAME_STOP:int = 3;
      
      private var m_mcNPC:MovieClip;
      
      private var m_mcNPCStart:MovieClip;
      
      private var m_mcNPCRun:MovieClip;
      
      private var m_mcNPCEnd:MovieClip;
      
      private var m_iState:int;
      
      private var m_iTotalTime:int;
      
      private var m_iChangePositionTime:int;
      
      private var m_iSpeed:Number = 0;
      
      private var m_iDir:int = 1;
      
      private var m_bIsFirst:Boolean = false;
      
      private var m_isPlayerMove:Boolean = false;
      
      private var m_isStart:Boolean = false;
      
      private var m_limitBuff:BuffLimitMoveToStop;
      
      public function ShortCutMoveToStop(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         super(param1,param2,param3);
      }
      
      override public function abs_update() : void
      {
         super.abs_update();
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_mcNPC = m_content["fla_mcNPC"];
         m_mcNPCStart = m_mcNPC["fla_mcStart"];
         m_mcNPCRun = m_mcNPC["fla_mcRun"];
         m_mcNPCEnd = m_mcNPC["fla_mcStop"];
         m_limitBuff = new BuffLimitMoveToStop(GameData.me);
         initNPC();
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         m_className = "SJ_MoveToStopPass_MainUI";
         m_resourceName = "MoveToStopUI";
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function refresh(param1:int) : void
      {
         if(!m_isStart)
         {
            return;
         }
         if(m_isPlayerMove)
         {
            return;
         }
         if(m_bIsFirst)
         {
            m_isPlayerMove = true;
            m_bIsFirst = false;
            CompeteViewControl.getInstance().playeCountBackAnimation();
            initNPC();
            m_iState = 0;
            updateNPCState();
            return;
         }
         var _loc3_:int = DateManage.getInstance().getTime().getTime() / 1000;
         var _loc2_:Number = MoveToStopControll.instance.iFreezeTstamp;
         var _loc4_:Number = MoveToStopControll.instance.iNextTstamp;
         if(_loc3_ < _loc2_)
         {
            if(m_iState != 3)
            {
               m_iState = 2;
            }
         }
         else if(_loc3_ < _loc4_)
         {
            m_iState = 1;
         }
         else if(m_iState != 3)
         {
            m_iState = 2;
         }
         updateNPCState();
      }
      
      public function destroy() : void
      {
      }
      
      private function updateNPCState() : void
      {
         if(m_mcNPCStart == null)
         {
            return;
         }
         m_mcNPCStart.stop();
         m_mcNPCRun.stop();
         m_mcNPCStart.visible = false;
         m_mcNPCRun.visible = false;
         m_mcNPCEnd.visible = false;
         switch(m_iState)
         {
            case 0:
               m_mcNPCStart.visible = true;
               m_mcNPCStart.play();
               m_mcNPCEnd.stop();
               break;
            case 1:
               m_mcNPCRun.visible = true;
               m_mcNPCRun.play();
               m_mcNPCEnd.stop();
               changeNPCPosition();
               break;
            case 2:
               m_mcNPCEnd.visible = true;
               m_mcNPCEnd.gotoAndPlay(1);
               m_iState = 3;
               break;
            case 3:
               m_mcNPCEnd.visible = true;
         }
      }
      
      private function changeNPCPosition() : void
      {
         m_iChangePositionTime = m_iChangePositionTime + 1;
         if(m_iChangePositionTime > 80)
         {
            m_iSpeed = Math.random() * 5;
         }
         m_mcNPC.x += m_iSpeed * m_iDir;
         m_mcNPC.scaleX = m_iDir;
         if(m_iDir == 1)
         {
            m_mcNPCStart["fla_mcItem"].scaleX = 1;
            m_mcNPCRun["fla_mcItem"].scaleX = 1;
            m_mcNPCEnd["fla_mcItem"].scaleX = 1;
         }
         else
         {
            m_mcNPCStart["fla_mcItem"].scaleX = -1;
            m_mcNPCRun["fla_mcItem"].scaleX = -1;
            m_mcNPCEnd["fla_mcItem"].scaleX = -1;
         }
         if(m_mcNPC.x > 650)
         {
            m_iDir = -1;
         }
         if(m_mcNPC.x < 100)
         {
            m_iDir = 1;
         }
      }
      
      public function isFirst(param1:Boolean) : void
      {
         m_isStart = false;
         m_bIsFirst = param1;
         m_isPlayerMove = false;
         if(!param1)
         {
            Global.g_LocalEvents.removeEventListener("STORY_SWITCH_MAP",onSwitchMapAddBuff);
            MoveToStopControll.instance.updateTsTamp(0,0);
            ondestroyBuff();
            CompeteViewControl.getInstance().removeAnimationOverListener(delayPlayPrepare);
         }
         else
         {
            Global.g_LocalEvents.addEventListener("STORY_SWITCH_MAP",onSwitchMapAddBuff);
            MoveToStopControll.instance.onCloseMoveToStopPanel();
         }
         initNPC();
      }
      
      private function onSwitchMapAddBuff(param1:GameEvent) : void
      {
         Global.g_LocalEvents.removeEventListener("STORY_SWITCH_MAP",onSwitchMapAddBuff);
         ondestroyBuff();
         BuffControl.getInstance().addClientBuff(m_limitBuff,GameData.me.id);
         CompeteViewControl.getInstance().addAnimationOverListener(delayPlayPrepare);
         m_isStart = true;
      }
      
      private function initNPC() : void
      {
         if(m_mcNPC == null)
         {
            return;
         }
         m_mcNPC.x = 100;
         m_iDir = 1;
         m_mcNPCStart["fla_mcItem"].scaleX = 1;
         m_mcNPCRun["fla_mcItem"].scaleX = 1;
         m_mcNPCEnd["fla_mcItem"].scaleX = 1;
         m_mcNPC.scaleX = m_iDir;
         m_iState = 0;
         m_mcNPCStart.stop();
         m_mcNPCRun.stop();
         m_mcNPCEnd.stop();
      }
      
      public function delayPlayPrepare(param1:Event) : void
      {
         m_isPlayerMove = false;
         ondestroyBuff();
      }
      
      private function ondestroyBuff() : void
      {
         if(m_limitBuff)
         {
            BuffControl.getInstance().removeBuff(GameData.g_id,m_limitBuff.id);
         }
      }
   }
}

