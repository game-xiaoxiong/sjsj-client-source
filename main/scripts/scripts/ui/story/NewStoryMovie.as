package ui.story
{
   import cfg.Global;
   import control.buff.BuffControl;
   import control.buff.client.BuffLimitNewGuideAll;
   import data.GameData;
   import flash.display.MovieClip;
   import uiComponent.window.F_window;
   import utils.DisplayObjectUtils;
   import utils.StringUtil;
   
   public class NewStoryMovie extends F_window
   {
      
      private static const PRE_NAME:Array = ["StoryMovie_","fla_","fla_awakeskill_"];
      
      private var m_strSwfName:String;
      
      private var m_funCallBack:Function;
      
      private var m_isMask:Boolean;
      
      private var m_nX:Number = 0;
      
      private var m_nY:Number = 0;
      
      private var m_type:int;
      
      private var m_iAlpha:Number = 1;
      
      private var m_limitAct:Boolean;
      
      private var m_limitBuff:BuffLimitNewGuideAll;
      
      private var m_mainViewClassName:String;
      
      public function NewStoryMovie(param1:String, param2:Function = null, param3:Boolean = true, param4:Number = 0, param5:Number = 0, param6:int = 0, param7:Number = 1, param8:Boolean = false, param9:Boolean = false)
      {
         var _loc10_:Array = null;
         m_type = param6;
         if(param1.indexOf(",") != -1)
         {
            _loc10_ = StringUtil.extractStringToArray(param1);
            m_strSwfName = _loc10_[0];
            m_mainViewClassName = _loc10_[1];
         }
         else
         {
            if(param1 == "SunRu" && param9)
            {
               param1 += "PiFu";
            }
            m_strSwfName = param1;
            m_mainViewClassName = PRE_NAME[m_type] + m_strSwfName;
         }
         m_funCallBack = param2;
         m_isMask = param3;
         m_nX = param4;
         m_nY = param5;
         m_iAlpha = param7;
         m_limitAct = param8;
         super();
         this.hasMask = m_isMask;
         this.closeByEsc = false;
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         hasMask = true;
         moveable = false;
         m_barType = 2;
         m_resourceList = [m_strSwfName];
      }
      
      override protected function createChildren() : void
      {
         if(m_isMask)
         {
            this.graphics.beginFill(0,m_iAlpha);
            this.graphics.drawRect(0,0,1000,600);
            this.graphics.endFill();
         }
         m_mainView = Global.g_ResourcesManager.getResForDisObj(m_mainViewClassName) as MovieClip;
         m_mainView.x = m_nX;
         m_mainView.y = m_nY;
         super.createChildren();
         m_mainView.gotoAndStop(1);
         m_mainView.addFrameScript(m_mainView.totalFrames - 1,onEnd);
         onPlayMovie();
      }
      
      override public function show() : void
      {
         super.show();
         if(m_limitAct)
         {
            m_limitBuff = new BuffLimitNewGuideAll(GameData.me);
            BuffControl.getInstance().addClientBuff(m_limitBuff,GameData.g_id);
         }
      }
      
      public function onPlayMovie() : void
      {
         m_mainView.gotoAndPlay(1);
      }
      
      private function onEnd() : void
      {
         DisplayObjectUtils.stopMovieClip(m_mainView);
         this.hide();
         if(m_funCallBack != null)
         {
            m_funCallBack(m_strSwfName);
         }
         if(m_limitBuff)
         {
            BuffControl.getInstance().removeBuff(GameData.g_id,m_limitBuff.id);
            m_limitBuff = null;
         }
      }
   }
}

