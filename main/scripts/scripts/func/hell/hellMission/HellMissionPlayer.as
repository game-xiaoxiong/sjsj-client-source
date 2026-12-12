package func.hell.hellMission
{
   import cfg.Global;
   import control.RenderControl;
   import control.data.DataActionControl;
   import control.data.DataSoulAvatarControl;
   import control.load.ResetBitmap;
   import data.PlayerData;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.hell.hellMap.HellMapControl;
   import render.role.Player4Story;
   import ui.commonComponent.CommonSubUI;
   import wx.core.UIComponent;
   
   public class HellMissionPlayer extends CommonSubUI
   {
      
      private var m_resetBitmap:ResetBitmap;
      
      private var m_player4Story:Player4Story;
      
      private var m_playerData:PlayerData;
      
      private var m_playerHolder:MovieClip;
      
      private var m_txtBuilderName:TextField;
      
      private var m_txtTalk:TextField;
      
      public function HellMissionPlayer(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         super(param1,param2,param3);
         m_txtTalk = m_content["fla_txtBubble"];
         m_txtTalk.mouseEnabled = false;
         m_txtBuilderName = m_content["fla_txtBuildName"];
         m_txtBuilderName.mouseEnabled = false;
         m_playerHolder = m_content["fla_mcPlayer4Story"];
         (m_content as MovieClip).buttonMode = true;
         m_content.addEventListener("click",onMouseClick);
      }
      
      private function onMouseClick(param1:MouseEvent) : void
      {
         HellMapControl.getInstance().openHellMissionSubPanel(m_uiIndex - 1);
      }
      
      public function update() : void
      {
         var _loc1_:int = 0;
         var _loc3_:String = null;
         if(HellMapControl.getInstance().funcData.testStatus < 3)
         {
            return;
         }
         var _loc2_:int = HellMapControl.getInstance().funcData.camp;
         _loc1_ = int(HellMapControl.SoulIdArr[_loc2_ - 1][m_uiIndex - 1]);
         m_txtBuilderName.text = HellMapControl.BuilderNameArr[m_uiIndex - 1];
         m_txtTalk.text = HellMapControl.BuilderTalkArr[m_uiIndex - 1];
         if(_loc1_ == 10154)
         {
            if(m_resetBitmap == null)
            {
               _loc3_ = DataSoulAvatarControl.getInstance().getBodyName(10154);
               m_resetBitmap = new ResetBitmap();
               m_resetBitmap.getBitmapDataByStr(_loc3_);
               this.m_content.addChildAt(m_resetBitmap,0);
            }
            return;
         }
         if(m_resetBitmap && m_resetBitmap.parent)
         {
            m_resetBitmap.parent.removeChild(m_resetBitmap);
         }
         if(m_player4Story == null)
         {
            onMakePlayer(_loc1_,0);
            m_playerHolder.addChild(m_player4Story);
            addRender();
         }
         else
         {
            updatePlayerSoul(_loc1_,0);
         }
         m_player4Story.visible = true;
      }
      
      private function updatePlayerSoul(param1:int, param2:int) : void
      {
         m_playerData.actID = 1;
         m_playerData.soulID = param1;
         m_playerData.classID = param1;
         m_playerData.level = param2;
         m_player4Story.reset(m_playerData);
      }
      
      public function addRender() : void
      {
         if(m_player4Story)
         {
            RenderControl.getInstance().addItem(m_player4Story);
         }
      }
      
      public function removeRender() : void
      {
         if(m_player4Story)
         {
            RenderControl.getInstance().removeItem(m_player4Story);
         }
      }
      
      private function onMakePlayer(param1:int, param2:int) : void
      {
         m_playerData = new PlayerData();
         m_playerData.h = 0;
         m_playerData.x = 0;
         m_playerData.y = 0;
         m_playerData.panelDir = 1;
         m_playerData.name = "";
         m_playerData.actID = 1;
         m_playerData.soulID = param1;
         m_playerData.classID = m_playerData.soulID;
         m_playerData.level = param2;
         m_playerData.HP = 99999;
         m_playerData.maxHP = 99999;
         m_player4Story = new Player4Story(Global.g_ResourcesManager,DataActionControl.getInstance(),RenderControl.getInstance());
         m_player4Story.reset(m_playerData);
         m_player4Story.showName = false;
      }
   }
}

