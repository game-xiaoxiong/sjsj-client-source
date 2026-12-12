package debuge.DebugView
{
   import cfg.*;
   import control.*;
   import control.map.*;
   import control.net.*;
   import control.ui.*;
   import data.*;
   import data.versionData.*;
   import event.*;
   import flash.display.*;
   import flash.events.*;
   import flash.geom.*;
   import flash.text.*;
   import flash.utils.*;
   import ui.base.*;
   import wx.component.*;
   
   public class DebugViewBase extends Panel
   {
      
      public static var m_skillMs:int;
      
      private var m_pointText:Label;
      
      private var m_versionText:Label;
      
      private var m_clickText:Label;
      
      private var m_gridButton:XyTextButton;
      
      private var m_isShowAttackArea:XyTextButton;
      
      private var m_isShowHurtArea:XyTextButton;
      
      private var m_xml:XML;
      
      private var m_mapID:int;
      
      private var m_mapName:String;
      
      private var m_pointHandle:uint;
      
      public function DebugViewBase()
      {
         super();
         initText();
         initButton();
         m_xml = Global.g_ResourcesManager.getResXML("propScene");
         if(Global.g_Stage)
         {
            Global.g_Stage.addEventListener("click",onViewRectClicked,true);
         }
         m_pointHandle = setInterval(updatePointText,500);
      }
      
      private function initText() : void
      {
         var _loc1_:TextFormat = new TextFormat("宋体",12,15787660,false);
         _loc1_.align = "right";
         _loc1_.leading = 3;
         var _loc2_:TextField = UIFactory.mkTmpText(0,0,false);
         _loc2_.defaultTextFormat = _loc1_;
         _loc2_.text = "当前地图：\n地图名称：\n当前坐标：\n场景人数：\n当前ping：\n客户端版本：\n服务端版本：\n点击坐标：";
         _loc2_.x = 10;
         _loc2_.y = 10;
         addChild(_loc2_);
         m_pointText = new Label();
         m_pointText.fontColor = 0;
         m_pointText.x = _loc2_.x + _loc2_.width;
         m_pointText.y = _loc2_.y;
         addChild(m_pointText);
         m_versionText = new Label();
         m_versionText.fontColor = 0;
         m_versionText.text = Version.getVersionStr() + "\nX.X.X.X";
         m_versionText.x = m_pointText.x;
         m_versionText.y = 85;
         addChild(m_versionText);
         m_clickText = new Label();
         m_clickText.fontColor = 0;
         m_clickText.text = "0, 0";
         m_clickText.x = m_pointText.x;
         m_clickText.y = m_versionText.y + m_versionText.height - 1;
         addChild(m_clickText);
      }
      
      private function initButton() : void
      {
         var _loc1_:int = 10;
         var _loc2_:int = 140;
         m_gridButton = new XyTextButton();
         m_gridButton.labelText = "地图网格";
         m_gridButton.x = _loc1_;
         m_gridButton.y = _loc2_;
         m_gridButton.addEventListener("click",mapGridHandler);
         addChild(m_gridButton);
         m_isShowAttackArea = new XyTextButton();
         m_isShowAttackArea.labelText = "技能区域";
         m_isShowAttackArea.x = m_gridButton.x + m_gridButton.width + 2;
         m_isShowAttackArea.y = _loc2_;
         m_isShowAttackArea.addEventListener("click",ShowAttackArea);
         addChild(m_isShowAttackArea);
         staticCFG.isShowAttackArea = 1;
         m_isShowHurtArea = new XyTextButton();
         m_isShowHurtArea.labelText = "受击区域";
         m_isShowHurtArea.x = m_isShowAttackArea.x;
         m_isShowHurtArea.y = m_isShowAttackArea.y + m_isShowAttackArea.height + 2;
         m_isShowHurtArea.addEventListener("click",showHurtArea);
         addChild(m_isShowHurtArea);
         staticCFG.isShowHurtArea = 1;
      }
      
      private function updatePointText() : void
      {
         if(!GameData.me)
         {
            return;
         }
         if(m_mapID != GameData.me.mapID)
         {
            m_mapID = GameData.me.mapID;
            m_mapName = m_xml.item.(@id == m_mapID).@name;
         }
         m_pointText.text = m_mapID + "\n" + m_mapName + "\n" + GameData.me.x.toFixed(1) + ", " + GameData.me.y.toFixed(1) + "\n" + GameData.g_playerList.size + "\n" + LogOnData.pingResult + " ms";
      }
      
      private function mapGridHandler(param1:MouseEvent) : void
      {
         MapGridControl.getInstance().enableDebug = !MapGridControl.getInstance().enableDebug;
      }
      
      private function ShowAttackArea(param1:MouseEvent) : void
      {
         staticCFG.isShowAttackArea++;
         if(staticCFG.isShowAttackArea > 2)
         {
            staticCFG.isShowAttackArea = 0;
         }
      }
      
      private function showHurtArea(param1:MouseEvent) : void
      {
         staticCFG.isShowHurtArea++;
         if(staticCFG.isShowHurtArea > 2)
         {
            staticCFG.isShowHurtArea = 0;
         }
      }
      
      private function onViewRectClicked(param1:MouseEvent) : void
      {
         if(stage == null)
         {
            return;
         }
         var _loc2_:Number = Number(stage.mouseX);
         var _loc3_:Number = Number(stage.mouseY);
         var _loc5_:Rectangle = MapRenderControl.getInstance().m_viewRect;
         if(_loc2_ > _loc5_.width || _loc3_ > _loc5_.height || _loc2_ < 0 || _loc3_ < 0)
         {
            return;
         }
         var _loc6_:Number = _loc5_.x + _loc2_;
         var _loc4_:Number = _loc5_.y + _loc3_;
         this.m_clickText.text = _loc6_ + "，" + _loc4_;
      }
      
      public function close() : void
      {
         if(this.m_pointHandle != 0)
         {
            clearInterval(this.m_pointHandle);
            this.m_pointHandle = 0;
         }
         Global.g_Stage.removeEventListener("click",this.onViewRectClicked,true);
         this.m_gridButton.removeEventListener("click",this.mapGridHandler);
         this.m_xml = null;
         this.m_pointText = null;
         this.m_versionText = null;
         this.m_clickText = null;
         this.m_gridButton = null;
      }
   }
}

