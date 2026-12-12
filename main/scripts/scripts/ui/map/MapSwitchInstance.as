package ui.map
{
   import animation.ITween;
   import cfg.Global;
   import cfg.constBuffByHandCFG;
   import control.TweenControl;
   import control.buff.BuffControl;
   import control.buff.client.BuffLimitMoveJump;
   import data.GameData;
   import event.LocalEvent;
   import flash.display.Bitmap;
   import flash.display.Sprite;
   import flash.text.StyleSheet;
   import flash.text.TextField;
   import ui.uiLoad.ModuleLoadControl;
   
   public final class MapSwitchInstance extends Sprite implements ITween
   {
      
      private static var m_switchScene:MapSwitchInstance;
      
      public static var g_isFinishflag:Boolean = true;
      
      private var m_id:int;
      
      private var m_infoTf:TextField;
      
      private var m_textBitmap:Bitmap;
      
      private var m_bgBitmap:Bitmap;
      
      private var m_xmlList:XMLList;
      
      private var m_outTime:int;
      
      private var m_midTime:int;
      
      private var m_alphaNum:Number;
      
      private var m_joinTime:int;
      
      private var m_xml:XML;
      
      private var m_count:int;
      
      private var m_style:StyleSheet;
      
      private var m_alphaTween:Number;
      
      public function MapSwitchInstance()
      {
         super();
         this.init();
      }
      
      public static function getInstance() : MapSwitchInstance
      {
         if(!m_switchScene)
         {
            m_switchScene = new MapSwitchInstance();
         }
         return m_switchScene;
      }
      
      private function init() : void
      {
         this.m_xml = Global.g_ResourcesManager.getResXML("switchScene");
         if(!this.m_xml)
         {
            throw new Error("缺失switchScene.xml文件");
         }
         this.m_style = new StyleSheet();
         this.m_infoTf = new TextField();
         this.m_infoTf.wordWrap = true;
         this.m_infoTf.multiline = true;
         this.m_textBitmap = new Bitmap();
         this.m_bgBitmap = new Bitmap();
      }
      
      public function switchInstance() : void
      {
         if(20102 == this.m_id)
         {
            this.clear();
            return;
         }
         if(g_isFinishflag)
         {
            return;
         }
         resetCfg();
         draw();
         TweenControl.getInstance().addTween(this);
      }
      
      public function setSwitchState(param1:int = 0) : void
      {
         this.m_id = param1;
         g_isFinishflag = false;
      }
      
      public function refresh(param1:int) : void
      {
         m_alphaNum = 0.002 * param1;
         this.m_count += param1;
         if(this.m_count < this.m_joinTime)
         {
            m_alphaTween += this.m_alphaNum;
            ModuleLoadControl.getInstance().alpha = m_alphaTween;
         }
         else if(this.m_count < this.m_midTime)
         {
            this.updata();
            ModuleLoadControl.getInstance().onProgress((m_count - m_joinTime) / 500,this);
         }
         else if(this.m_count < this.m_outTime)
         {
            m_alphaTween -= m_alphaNum;
            alpha = m_alphaTween;
            ModuleLoadControl.getInstance().alpha = alpha;
         }
         else
         {
            this.clear();
         }
      }
      
      public function setShowSoulChange(param1:Boolean) : void
      {
      }
      
      private function updata() : void
      {
         if(g_isFinishflag)
         {
            return;
         }
         g_isFinishflag = true;
         Global.g_SceneManager.layerSprite.visible = true;
         Global.g_LocalEvents.dispatchEvent(new LocalEvent("switchInstanceAnimationMid"));
      }
      
      private function resetCfg() : void
      {
         g_isFinishflag = false;
         this.m_count = 0;
         alpha = 1;
         m_joinTime = 500;
         m_midTime = 1000;
         m_outTime = 1500;
         BuffControl.getInstance().addClientBuff(new BuffLimitMoveJump(GameData.me),GameData.g_id);
      }
      
      private function draw() : void
      {
         this.graphics.beginFill(0,1);
         this.graphics.drawRect(0,0,1000,560);
         this.graphics.endFill();
         m_alphaTween = 0.2;
         alpha = 1;
         Global.g_SceneManager.LayerTop.addChildAt(this,0);
         Global.g_SceneManager.layerSprite.visible = false;
         ModuleLoadControl.getInstance().target = this;
         ModuleLoadControl.getInstance().onProgress(0,this);
      }
      
      private function clear() : void
      {
         g_isFinishflag = true;
         TweenControl.getInstance().removeTween(this);
         if(parent)
         {
            parent.removeChild(this);
         }
         if(this.m_textBitmap && this.m_textBitmap.bitmapData)
         {
            this.m_textBitmap.bitmapData.dispose();
         }
         this.graphics.clear();
         this.m_xmlList = null;
         Global.g_SceneManager.layerSprite.visible = true;
         Global.g_LocalEvents.dispatchEvent(new LocalEvent("switchInstanceAnimationEnd"));
         BuffControl.getInstance().removeBuff(GameData.g_id,constBuffByHandCFG.BUFF_LIMETE_MOVE_JUMP);
         ModuleLoadControl.getInstance().onComplete(this);
         alpha = 1;
         ModuleLoadControl.getInstance().alpha = 1;
      }
      
      public function destroy() : void
      {
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
   }
}

