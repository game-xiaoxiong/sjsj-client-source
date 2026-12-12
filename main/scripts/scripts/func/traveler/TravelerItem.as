package func.traveler
{
   import cfg.Global;
   import control.RenderControl;
   import control.data.DataActionControl;
   import data.PlayerData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import render.role.Player4Story;
   import uiComponent.button.F_button;
   
   public class TravelerItem
   {
      
      private var m_iIndex:int;
      
      private var m_mcItem:MovieClip;
      
      private var m_mcMovie:MovieClip;
      
      private var m_mcPlayer:MovieClip;
      
      private var m_btnSelete:F_button;
      
      private var m_mcHolder:MovieClip;
      
      private var m_playerImage:Player4Story;
      
      private var m_playerData:PlayerData;
      
      public function TravelerItem(param1:MovieClip, param2:int)
      {
         super();
         m_iIndex = param2;
         m_mcItem = param1;
         initItem();
      }
      
      private function initItem() : void
      {
         m_mcMovie = m_mcItem["fla_mcMovie"];
         m_mcMovie.mouseChildren = false;
         m_mcMovie.mouseEnabled = false;
         m_mcMovie.addFrameScript(m_mcMovie.totalFrames - 1,onEnd);
         m_mcPlayer = m_mcItem["fla_mcPlayer"];
         m_mcPlayer.mouseChildren = false;
         m_mcPlayer.mouseEnabled = false;
         m_btnSelete = new F_button(m_mcItem["fla_btnSelete"]);
         m_mcHolder = m_mcPlayer["fla_mcHodler"];
      }
      
      public function addInit() : void
      {
         m_btnSelete.addEventListener("click",onClick);
      }
      
      public function removeInit() : void
      {
         m_btnSelete.removeEventListener("click",onClick);
         if(m_playerImage)
         {
            RenderControl.getInstance().removeItem(m_playerImage);
         }
      }
      
      public function updateData() : void
      {
         if(m_iIndex == TravelerControll.instance.iSeletedItemIndex)
         {
            m_mcMovie.gotoAndPlay(1);
            m_mcMovie.visible = true;
         }
         else
         {
            m_mcMovie.stop();
            m_mcMovie.visible = false;
         }
      }
      
      private function onEnd() : void
      {
         m_mcMovie.stop();
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         TravelerControll.instance.iSeletedItemIndex = m_iIndex;
         TravelerControll.instance.onUpdateSeletePanel();
      }
      
      public function updateSoul() : void
      {
         var _loc1_:PropBaseData = TravelerControll.instance.soul;
         m_playerData = new PlayerData();
         m_playerData.h = 0;
         m_playerData.panelDir = -1;
         m_playerData.name = "";
         m_playerData.actID = 1;
         m_playerData.soulID = _loc1_.itemId;
         m_playerData.classID = m_playerData.soulID;
         m_playerData.suitSoulId = m_iIndex * 100;
         m_playerData.HP = 99999;
         m_playerData.maxHP = 99999;
         switch(m_iIndex)
         {
            case 0:
               m_playerData.iRevengeStatus = 0;
               m_playerData.iShieldStatus = 0;
               break;
            case 1:
               m_playerData.iRevengeStatus = 0;
               m_playerData.iShieldStatus = 1;
               break;
            case 2:
               m_playerData.iRevengeStatus = 1;
               m_playerData.iShieldStatus = 0;
         }
         if(m_playerImage)
         {
            m_playerImage.showName = false;
            m_playerImage.changeActId = true;
            m_playerImage.reset(m_playerData);
         }
         else
         {
            m_playerImage = new Player4Story(Global.g_ResourcesManager,DataActionControl.getInstance(),RenderControl.getInstance());
            m_playerImage.reset(m_playerData);
            m_playerImage.showName = false;
            m_mcHolder.addChild(m_playerImage);
         }
         RenderControl.getInstance().addItem(m_playerImage);
         if(m_iIndex == 0)
         {
            if(TravelerControll.instance.iComsume > 0)
            {
               m_mcItem.visible = false;
            }
            else
            {
               m_mcItem.visible = true;
            }
         }
         else if(TravelerControll.instance.iComsume > 0)
         {
            if(m_iIndex == 1)
            {
               m_mcItem.x = 250;
            }
            else
            {
               m_mcItem.x = 550;
            }
         }
         else if(m_iIndex == 1)
         {
            m_mcItem.x = 400;
         }
         else
         {
            m_mcItem.x = 630;
         }
      }
   }
}

