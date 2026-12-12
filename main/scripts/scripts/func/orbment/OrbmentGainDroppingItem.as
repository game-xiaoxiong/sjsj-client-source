package func.orbment
{
   import cfg.Global;
   import control.load.ResetBitmap;
   import flash.display.MovieClip;
   
   public class OrbmentGainDroppingItem
   {
      
      private var m_content:MovieClip;
      
      private var m_holder:MovieClip;
      
      public function OrbmentGainDroppingItem(param1:String, param2:int)
      {
         super();
         m_content = Global.g_ResourcesManager.getResForDisObj("SJ_Orbment_Dropping" + param2) as MovieClip;
         m_content.x = Math.random() * 25 + 35;
         m_content.y = -Math.random() * 10;
         m_holder = m_content["fla_mcBitmapHolder"] as MovieClip;
         while(m_holder.numChildren > 0)
         {
            m_holder.removeChildAt(0);
         }
         m_holder.addChild(new ResetBitmap(param1));
         m_content.gotoAndStop(1);
      }
      
      public function getMovieClip() : MovieClip
      {
         return m_content;
      }
      
      public function playNextFrame() : void
      {
         if(m_content.currentFrame < m_content.totalFrames)
         {
            m_content.nextFrame();
         }
      }
   }
}

