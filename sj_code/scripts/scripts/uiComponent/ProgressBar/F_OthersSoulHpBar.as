package uiComponent.ProgressBar
{
   import cfg.Global;
   import control.AbsSceneManager;
   import control.events.DataRoleEvent;
   import data.GameData;
   import data.PlayerData;
   import data.propData.PropBaseData;
   import flash.display.BitmapData;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_playerName;
   import utils.ColorTool;
   import utils.SWFUtils;
   import wx.core.UIComponent;
   
   public class F_OthersSoulHpBar extends UIComponent
   {
      
      private var m_playerName:F_playerName;
      
      private var m_grid:F_absGrid;
      
      private var m_hpBar:F_expBar;
      
      private var m_playerData:PlayerData;
      
      public function F_OthersSoulHpBar(param1:MovieClip)
      {
         super();
         this.addChild(param1);
         this.initName(param1);
         this.layer = AbsSceneManager.LAYER_FACE;
      }
      
      private function initName(param1:MovieClip) : void
      {
         this.m_playerName = new F_playerName(param1["fla_txtPlayerName"] as TextField);
         this.m_grid = new F_absGrid(0,param1["fla_mcItem"] as MovieClip);
         var _loc2_:BitmapData = Global.g_ResourcesManager.namespace1::getResForBitmap("SJ_ChangeSoul_HP_Bar");
         this.m_hpBar = new F_expBar(_loc2_);
         SWFUtils.replaceDisplayObject(param1["fla_mcHpBar"],this.m_hpBar);
      }
      
      public function set playerId(param1:int) : void
      {
         if(Boolean(this.m_playerData))
         {
            this.m_playerData.removeEventListener(DataRoleEvent.CHANGE_HP,this.onHpChange);
         }
         if(param1 == GameData.g_id)
         {
            this.m_playerData = GameData.me;
         }
         else
         {
            this.m_playerData = GameData.g_playerList.getPlayer(param1);
         }
         if(Boolean(this.m_playerData))
         {
            this.m_playerData.addEventListener(DataRoleEvent.CHANGE_HP,this.onHpChange);
         }
         this.update();
      }
      
      public function set playerData(param1:PlayerData) : void
      {
         if(Boolean(param1))
         {
            this.playerId = param1.id;
         }
         else
         {
            this.playerId = 0;
         }
      }
      
      private function onHpChange(param1:DataRoleEvent) : void
      {
         this.update();
      }
      
      private function update() : void
      {
         if(!this.m_playerData)
         {
            this.visible = false;
            return;
         }
         this.visible = true;
         this.m_playerName.update(this.m_playerData);
         var _loc1_:PropBaseData = GameData.g_propList.getProp(this.m_playerData.soulID);
         this.m_grid.addOrUpdateIcon(_loc1_);
         this.m_hpBar.nowValue = this.m_playerData.HP / this.m_playerData.maxHP * 100;
         if(this.m_playerData.HP <= 0)
         {
            this.filters = ColorTool.FILTER_GREY_COLOR;
         }
         else
         {
            this.filters = [];
         }
      }
   }
}

namespace namespace1 = "control.load:IBitmapDataHolder";
