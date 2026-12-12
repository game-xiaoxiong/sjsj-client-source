package ui.skin
{
   import cfg.Global;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import ui.base.UIFactory;
   import wx.component.StatelessType;
   import wx.core.EdgeMetrics;
   import wx.skin.StatefulSkinBase;
   
   public class SelectServerSkin extends StatefulSkinBase
   {
      
      private var m_upState:DisplayObject;
      
      private var m_overState:MovieClip;
      
      private var m_popularity:MovieClip;
      
      private var m_edgeMetrics:EdgeMetrics;
      
      private var displayObject:DisplayObject;
      
      private var m_completed:Boolean = true;
      
      private var m_currentState:StatelessType;
      
      public function SelectServerSkin(param1:String, param2:String)
      {
         super();
         this.fromBitMap(param1,param2);
      }
      
      override public function get edgeMetrics() : EdgeMetrics
      {
         if(!this.m_edgeMetrics)
         {
            this.m_edgeMetrics = new EdgeMetrics(3,0,3,0);
         }
         return this.m_edgeMetrics;
      }
      
      private function fromBitMap(param1:String, param2:String) : void
      {
         this.m_upState = UIFactory.getBitmap(param1);
         this.addChildren(this.m_upState,true);
         this.m_overState = Global.g_ResourcesManager.namespace1::getResForDisObj(param2) as MovieClip;
         this.m_overState.gotoAndStop(0);
         this.addChildren(this.m_overState,false);
         this.m_popularity = Global.g_ResourcesManager.namespace1::getResForDisObj("SelectServer_Popularity") as MovieClip;
         this.m_popularity.gotoAndStop(1);
         this.m_popularity.x = 185;
         this.m_popularity.y = 15;
         this.addChildren(this.m_popularity,true);
      }
      
      private function addChildren(param1:DisplayObject, param2:Boolean) : void
      {
         param1.visible = param2;
         this.addChild(param1);
      }
      
      override public function updateDisplayList(param1:int, param2:int, param3:StatelessType) : void
      {
         super.updateDisplayList(param1,param2,param3);
         if(param3 == StatelessType.OVER || param3 == StatelessType.SELECTED_OVER)
         {
            if(this.m_completed = true)
            {
               this.m_overState.x = 3;
               this.m_popularity.x = 188;
               this.m_overState.gotoAndPlay(0);
               this.m_overState.visible = true;
               this.m_upState.visible = false;
               this.m_completed = false;
            }
         }
         else
         {
            this.m_overState.x = 0;
            this.m_popularity.x = 185;
            this.m_overState.gotoAndStop(0);
            this.m_overState.visible = false;
            this.m_upState.visible = true;
            this.m_completed = true;
         }
      }
      
      public function setPopularity(param1:Number) : void
      {
         if(param1 == -1)
         {
            this.m_popularity.gotoAndStop(6);
         }
         else if(param1 > 5)
         {
            this.m_popularity.gotoAndStop(5);
         }
         else
         {
            this.m_popularity.gotoAndStop(param1);
         }
      }
   }
}

namespace namespace1 = "control.load:IBitmapDataHolder";
