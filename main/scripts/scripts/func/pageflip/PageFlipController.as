package func.pageflip
{
   public class PageFlipController
   {
      
      private static var m_instance:PageFlipController;
      
      private var m_book:FlipBook;
      
      public function PageFlipController()
      {
         super();
      }
      
      public static function get instance() : PageFlipController
      {
         if(m_instance == null)
         {
            m_instance = new PageFlipController();
         }
         return m_instance;
      }
      
      public function onOpenBook() : void
      {
         if(m_book == null)
         {
            m_book = new FlipBook();
         }
         if(!m_book.isPopUp)
         {
            m_book.show();
         }
      }
   }
}

