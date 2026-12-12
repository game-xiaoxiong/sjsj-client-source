package func.orbment
{
   import control.load.ResetBitmap;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import uiComponent.ProgressBar.F_progressBar;
   import uiComponent.text.F_label;
   import wx.core.UIComponent;
   
   public class OrbmentGainItem extends UIComponent
   {
      
      private static const DELTATIME_PER_ORBMENT:int = 100;
      
      private static const ABOUT_FRAMES:int = 15;
      
      private var m_content:MovieClip;
      
      private var m_id:int;
      
      private var m_data:OrbmentGainItemData;
      
      private var m_bar:F_progressBar;
      
      private var m_txtOwn:F_label;
      
      private var m_txtGain:F_label;
      
      private var m_mcHolder:MovieClip;
      
      private var m_DroppingItems:Vector.<OrbmentGainDroppingItem>;
      
      private var m_item:OrbmentGainDroppingItem;
      
      private var m_time:int;
      
      private var m_dstTime:int;
      
      private var m_count:int;
      
      private var m_chance:Number;
      
      private var m_isQuickEnd:Boolean = false;
      
      public function OrbmentGainItem(param1:MovieClip, param2:int)
      {
         super();
         m_content = param1;
         m_id = param2;
         initPanel();
      }
      
      private function initPanel() : void
      {
         m_bar = new F_progressBar(m_content["fla_mcGainBar"] as MovieClip);
         m_mcHolder = m_content["fla_mcBitmapHolder"] as MovieClip;
         while(m_mcHolder.numChildren > 0)
         {
            m_mcHolder.removeChildAt(0);
         }
         m_mcHolder.addChild(new ResetBitmap(OrbmentModule.SEPITH_NAME[m_id]));
         m_txtOwn = new F_label(m_content["fla_txtTotalNum"] as TextField);
         m_txtGain = new F_label(m_content["fla_txtGainNum"] as TextField);
         m_DroppingItems = new Vector.<OrbmentGainDroppingItem>();
         resetData();
      }
      
      public function quickEnd() : void
      {
         m_isQuickEnd = true;
         m_txtGain.text = m_data.gain.toString();
         m_txtOwn.text = m_data.own.toString();
         m_bar.nowValue = int(m_dstTime / 15);
      }
      
      public function refresh(param1:int) : Boolean
      {
         if(m_isQuickEnd)
         {
            return true;
         }
         for each(m_item in m_DroppingItems)
         {
            m_item.playNextFrame();
         }
         if(m_count < m_data.gain && Math.random() < m_chance)
         {
            m_count = m_count + 1;
            m_item = new OrbmentGainDroppingItem(OrbmentModule.ATTR_NAME[m_id],int(Math.random() * 5));
            m_content.addChild(m_item.getMovieClip());
            m_DroppingItems.push(m_item);
            if(m_DroppingItems.length > 10)
            {
               m_item = m_DroppingItems.shift();
               m_content.removeChild(m_item.getMovieClip());
            }
         }
         m_time += param1;
         if(m_time > m_dstTime)
         {
            m_txtGain.text = "+ " + m_count.toString();
            m_bar.nowValue = int(m_dstTime / 15);
         }
         else
         {
            m_txtGain.text = "+ " + (int(Math.random() * 99)).toString();
            m_bar.nowValue = int(m_time / 15);
         }
         if(m_time > 4000)
         {
            m_chance = 1;
         }
         if(m_count >= m_data.gain)
         {
            return true;
         }
         return false;
      }
      
      public function resetData() : int
      {
         m_data = OrbmentGainControl.getInstance().gainData[m_id] as OrbmentGainItemData;
         m_time = 0;
         m_count = 0;
         if(m_data.gain > 15)
         {
            m_dstTime = 15 * 100;
            m_chance = 0.01 * m_data.gain;
         }
         else
         {
            m_dstTime = m_data.gain * 100;
            m_chance = 0.15;
         }
         m_bar.nowValue = 1;
         m_txtOwn.text = m_data.own.toString();
         m_txtGain.text = "+ 0";
         m_isQuickEnd = false;
         return m_data.gain;
      }
      
      public function clearItem() : void
      {
         while(m_DroppingItems.length > 0)
         {
            m_item = m_DroppingItems.pop();
            m_content.removeChild(m_item.getMovieClip());
         }
      }
   }
}

